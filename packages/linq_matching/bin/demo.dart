// Run: dart run bin/demo.dart
import 'package:linq_matching/linq_matching.dart';

RideRequest r(int id, String name, String pName, double pLat, double pLng,
        String dName, double dLat, double dLng, int h, int m,
        {int flex = 15, double maxDetour = 5, RideType type = RideType.car,
        int done = 30, int cancelled = 1, int noShows = 0}) =>
    RideRequest(
      id: id, userName: name, pickupName: pName, destinationName: dName,
      pickupLat: pLat, pickupLng: pLng, destinationLat: dLat, destinationLng: dLng,
      departureTime: DateTime(2026, 12, 21, h, m), flexibilityMinutes: flex,
      maxDetourKm: maxDetour, rideType: type,
      completedRides: done, cancelledRides: cancelled, noShows: noShows,
    );

void main() {
  const gLat = 17.4401, gLng = 78.3489; // Gachibowli (approximate demo coordinates)
  final me = r(1, 'Rahul', 'Ameerpet', 17.4375, 78.4483, 'Gachibowli', gLat, gLng, 8, 30);
  final pool = [
    r(2, 'Kiran', 'SR Nagar', 17.4417, 78.4437, 'Gachibowli', gLat, gLng, 8, 45, done: 45, cancelled: 2),
    r(3, 'Arjun', 'Moosapet', 17.4640, 78.4260, 'Gachibowli', gLat, gLng, 8, 30, done: 18, cancelled: 3),
    r(4, 'Priya', 'Begumpet', 17.4440, 78.4640, 'Hitech City', 17.4435, 78.3772, 8, 35, done: 60, cancelled: 2),
    r(5, 'Sana', 'Secunderabad', 17.4399, 78.4983, 'Gachibowli', gLat, gLng, 8, 30),
    r(6, 'Vikram', 'Ameerpet', 17.4375, 78.4483, 'Gachibowli', gLat, gLng, 8, 30, type: RideType.bike),
    r(7, 'Neha', 'Ameerpet', 17.4375, 78.4483, 'Gachibowli', gLat, gLng, 11, 0),
    r(8, 'Dev', 'Ameerpet', 17.4375, 78.4483, 'Gachibowli', gLat, gLng, 8, 30, done: 2, cancelled: 8, noShows: 4),
  ];
  final svc = MatchingService();

  void print3(String title, List<MatchResult> list) {
    print('\n=== $title ===');
    if (list.isEmpty) print('No compatible partner found.');
    for (var i = 0; i < list.length; i++) {
      final m = list[i];
      print('Match ${i + 1} - ${m.candidateName}  ${m.score}/100  '
          '(route ${m.routeScore}, time ${m.timeScore}, detour ${m.detourScore}, reliability ${m.reliabilityScore})');
      print('   ${m.explanation}');
    }
  }

  print3('Scenario A: top matches for ${me.userName}', svc.findMatches(me, pool));

  print('\n--- Rejected candidates ---');
  for (final m in svc.evaluateAll(me, pool).where((x) => !x.eligible)) {
    print('${m.candidateName}: ${m.explanation}');
  }

  final chosen = svc.findMatches(me, pool).first;
  print('\n${me.userName} confirms ${chosen.candidateName}... then ${chosen.candidateName} cancels.');
  print3('Scenario B: backup recommendation',
      svc.findBackup(me, pool, cancelledPartnerIds: {chosen.candidateId}));
}
