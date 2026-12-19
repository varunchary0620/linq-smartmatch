import 'package:shared_contract/shared_contract.dart';
import 'package:test/test.dart';

void main() {
  group('Shared contract compiles and holds invariants', () {
    test('RideRequest mirrors required fields and round-trips JSON', () {
      final r = SampleData.rahulPassenger;
      expect(r.userName, 'Rahul');
      expect(r.role, 'passenger');
      expect(r.rideType, 'car');
      expect(r.status, 'available');
      expect(r.pickupLatitude, closeTo(17.4375, 0.0001));
      expect(r.dropLongitude, closeTo(78.3489, 0.0001));
      expect(r.departureTime.isUtc, isTrue);
      expect(r.createdAt.isUtc, isTrue);

      final json = r.toJson();
      final roundTrip = RideRequest.fromJson(json);
      expect(roundTrip.userName, r.userName);
      expect(roundTrip.pickupLatitude, r.pickupLatitude);
      expect(roundTrip.departureTime, r.departureTime);
      expect(roundTrip.id, r.id);
    });

    test('MatchResult mirrors required fields and round-trips JSON', () {
      final m = SampleData.mockTop3ForRahul.first;
      expect(m.routeLabel, 'High');
      expect(m.compatibilityScore, greaterThan(m.routeScore - 100));
      expect(m.candidate.userName, 'Kiran');

      final roundTrip = MatchResult.fromJson(m.toJson());
      expect(roundTrip.candidate.userName, 'Kiran');
      expect(roundTrip.compatibilityScore, m.compatibilityScore);
      expect(roundTrip.estimatedDetourKm, m.estimatedDetourKm);
    });

    test('MatchingService signature is implementable (pure function)', () {
      final service = _FakeMatchingService();
      final results = service.findMatches(
        SampleData.rahulPassenger,
        SampleData.compatibleCandidates,
        limit: 3,
      );
      // Contract: returns sorted list capped at limit (3 here).
      expect(results, hasLength(3));
      expect(results.first.candidate.userName, 'Kiran');
      // Sorted desc by compatibilityScore.
      final scores = results.map((r) => r.compatibilityScore).toList();
      final sorted = [...scores]..sort((a, b) => b.compareTo(a));
      expect(scores, sorted);
    });

    test('sample data provides 5 compatible and 3 incompatible candidates', () {
      expect(SampleData.compatibleCandidates, hasLength(5));
      expect(SampleData.incompatibleCandidates, hasLength(3));
      expect(
        SampleData.incompatibleCandidates
            .every((r) => r.userName.startsWith('INCOMPATIBLE_')),
        isTrue,
      );
    });

    test('mock results are sorted desc and capped shape is usable', () {
      final scores =
          SampleData.mockTop3ForRahul.map((m) => m.compatibilityScore).toList();
      final sorted = [...scores]..sort((a, b) => b.compareTo(a));
      expect(scores, sorted);
      expect(SampleData.mockTop3ForRahul.length, lessThanOrEqualTo(3));
    });
  });
}

class _FakeMatchingService implements MatchingService {
  @override
  List<MatchResult> findMatches(
    RideRequest request,
    List<RideRequest> candidates, {
    int limit = 3,
  }) {
    // Demonstrates the contract: pure, returns sorted/capped MatchResult list.
    final matches = candidates
        .where((c) => c.rideType == request.rideType)
        .take(limit)
        .map(
          (c) => MatchResult(
            candidate: c,
            compatibilityScore: 90.0,
            routeScore: 90.0,
            timeScore: 90.0,
            detourScore: 90.0,
            reliabilityScore: c.reliabilityScore,
            estimatedDetourKm: 1.0,
            routeLabel: 'High',
          ),
        )
        .toList();
    matches
        .sort((a, b) => b.compatibilityScore.compareTo(a.compatibilityScore));
    return matches;
  }
}
