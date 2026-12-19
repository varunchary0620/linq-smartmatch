import 'package:linq_matching/linq_matching.dart';
import 'package:test/test.dart';

// Demo coordinates (approximate): Ameerpet -> Gachibowli, Hyderabad.
RideRequest req({
  int id = 1,
  String name = 'Rahul',
  double pLat = 17.4375,
  double pLng = 78.4483,
  double dLat = 17.4401,
  double dLng = 78.3489,
  DateTime? dep,
  int flex = 15,
  double maxDetour = 5.0,
  RideType type = RideType.car,
  bool recurring = false,
  String status = 'open',
  int done = 20,
  int cancelled = 1,
  int noShows = 0,
}) =>
    RideRequest(
      id: id,
      userName: name,
      pickupLat: pLat,
      pickupLng: pLng,
      destinationLat: dLat,
      destinationLng: dLng,
      departureTime: dep ?? DateTime(2026, 12, 21, 8, 30),
      flexibilityMinutes: flex,
      maxDetourKm: maxDetour,
      rideType: type,
      isRecurring: recurring,
      status: status,
      completedRides: done,
      cancelledRides: cancelled,
      noShows: noShows,
    );

void main() {
  final svc = MatchingService();
  final me = req(id: 1);

  test('01 haversine: zero distance and a known city distance', () {
    expect(haversineKm(17.4, 78.4, 17.4, 78.4), closeTo(0, 1e-9));
    final d = haversineKm(17.4375, 78.4483, 17.4401, 78.3489);
    expect(d, inInclusiveRange(9.5, 11.5)); // Ameerpet -> Gachibowli ~10.6 km
  });

  test('02 same pickup and destination -> very high score', () {
    final r = svc.evaluate(me, req(id: 2, name: 'Twin'));
    expect(r.eligible, isTrue);
    expect(r.routeScore, 100);
    expect(r.timeScore, 100);
    expect(r.score, greaterThan(95));
  });

  test('03 nearby pickup, same destination -> eligible and strong', () {
    final r = svc.evaluate(
        me, req(id: 2, name: 'Kiran', pLat: 17.4417, pLng: 78.4437));
    expect(r.eligible, isTrue);
    expect(r.pickupDistanceKm, lessThan(1.0));
    expect(r.score, inInclusiveRange(85, 100));
  });

  test('04 partial route (destination along the same road) -> eligible, lower route score', () {
    // Madhapur lies roughly between Ameerpet and Gachibowli.
    final r = svc.evaluate(me, req(id: 2, name: 'Partial', dLat: 17.4485, dLng: 78.3908));
    expect(r.eligible, isTrue);
    expect(r.partialRoute, isTrue);
    expect(r.routeScore, lessThan(90));
  });

  test('05 different departure time -> rejected', () {
    final r = svc.evaluate(me, req(id: 2, dep: DateTime(2026, 12, 21, 9, 30)));
    expect(r.eligible, isFalse);
    expect(r.rejectionReasons.join(' '), contains('departure'));
    expect(svc.findMatches(me, [req(id: 2, dep: DateTime(2026, 12, 21, 9, 30))]), isEmpty);
  });

  test('06 excessive detour -> rejected', () {
    final tight = req(id: 1, maxDetour: 1.0);
    final far = req(id: 2, pLat: 17.4126, pLng: 78.4482, maxDetour: 1.0); // Banjara Hills
    final r = svc.evaluate(tight, far);
    expect(r.eligible, isFalse);
    expect(r.rejectionReasons.join(' '), contains('detour'));
  });

  test('07 different ride type -> rejected', () {
    final r = svc.evaluate(me, req(id: 2, type: RideType.bike));
    expect(r.eligible, isFalse);
    expect(r.rejectionReasons.join(' '), contains('ride types'));
  });

  test('08 high reliability outranks low reliability (otherwise identical)', () {
    final high = req(id: 2, name: 'Steady', done: 80, cancelled: 1);
    final low = req(id: 3, name: 'Flaky', done: 6, cancelled: 4, noShows: 1);
    final ranked = svc.findMatches(me, [low, high]);
    expect(ranked.first.candidateId, 2);
    expect(ranked.first.score, greaterThan(ranked.last.score));
  });

  test('09 reliability depends on ratio, not just ride count', () {
    expect(computeReliability(50, 1, 0), greaterThan(computeReliability(3, 0, 0)));
    expect(computeReliability(5, 0, 0), greaterThan(computeReliability(10, 10, 0)));
    expect(computeReliability(10, 0, 2), lessThan(computeReliability(10, 2, 0)));
  });

  test('10 very unreliable candidate is rejected', () {
    final r = svc.evaluate(me, req(id: 2, done: 2, cancelled: 8, noShows: 4));
    expect(r.eligible, isFalse);
    expect(r.rejectionReasons.join(' '), contains('reliability'));
  });

  test('11 recurring commuters match on time of day across dates', () {
    final mine = req(id: 1, recurring: true);
    final theirs = req(id: 2, recurring: true, dep: DateTime(2026, 12, 28, 8, 30));
    final r = svc.evaluate(mine, theirs);
    expect(r.eligible, isTrue);
    expect(r.bothRecurring, isTrue);
    expect(r.timeScore, 100);
    // Same dates but not recurring -> windows a week apart, rejected.
    final r2 = svc.evaluate(req(id: 1), req(id: 2, dep: DateTime(2026, 12, 28, 8, 30)));
    expect(r2.eligible, isFalse);
  });

  test('12 no available match -> empty list', () {
    expect(svc.findMatches(me, []), isEmpty);
    final farAway = req(id: 2, pLat: 17.55, pLng: 78.60, dLat: 17.60, dLng: 78.70);
    expect(svc.findMatches(me, [farAway]), isEmpty);
  });

  test('13 returns top three, sorted high to low', () {
    final pool = [
      for (var i = 0; i < 5; i++)
        req(id: 2 + i, name: 'C$i', pLng: 78.4483 + [0.0, 0.005, 0.01, 0.02, 0.04][i]),
    ];
    final r = svc.findMatches(me, pool);
    expect(r.length, 3);
    for (var i = 0; i < r.length - 1; i++) {
      expect(r[i].score, greaterThanOrEqualTo(r[i + 1].score));
    }
    expect(r.first.candidateId, 2);
  });

  test('14 final score follows the 0.35/0.25/0.20/0.20 formula', () {
    final r = svc.evaluate(me, req(id: 2, pLat: 17.4417, pLng: 78.4437, dep: DateTime(2026, 12, 21, 8, 40)));
    final expected = 0.35 * r.routeScore + 0.25 * r.timeScore + 0.20 * r.detourScore + 0.20 * r.reliabilityScore;
    expect(r.score, closeTo(expected, 0.3)); // components are rounded to 1 decimal
  });

  test('15 backup matching excludes the cancelled partner', () {
    final pool = [
      for (var i = 0; i < 4; i++)
        req(id: 2 + i, name: 'C$i', pLng: 78.4483 + [0.0, 0.005, 0.01, 0.02][i]),
    ];
    final first = svc.findMatches(me, pool).first;
    final backup = svc.findBackup(me, pool, cancelledPartnerIds: {first.candidateId});
    expect(backup, isNotEmpty);
    expect(backup.first.candidateId, isNot(first.candidateId));
    expect(backup.first.candidateId, 3);
  });

  test('16 non-open candidates are never matched', () {
    expect(svc.findMatches(me, [req(id: 2, status: 'confirmed')]), isEmpty);
  });

  test('17 invalid weights are refused', () {
    expect(() => MatchingService(config: const MatchingConfig(weightRoute: 0.5)),
        throwsArgumentError);
  });
}
