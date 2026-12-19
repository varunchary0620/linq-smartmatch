import 'package:linq_smartmatch_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given RideMatch endpoint', (sessionBuilder, endpoints) {
    final riderSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'ride-match-test-rider',
        {},
      ),
    );

    test('finds, confirms, and recovers from a cancelled match', () async {
      final seeded = await endpoints.rideMatch.seedDemoData(riderSession);
      expect(seeded, 7);
      expect(await endpoints.rideMatch.seedDemoData(riderSession), 0);

      final request = await endpoints.rideMatch.createRequest(
        riderSession,
        RideRequestDraft(
          userName: 'Test rider',
          pickupName: 'Ameerpet',
          destinationName: 'Gachibowli',
          pickupLat: 17.4375,
          pickupLng: 78.4483,
          destinationLat: 17.4401,
          destinationLng: 78.3489,
          departureTime: DateTime.now().toUtc().add(
            const Duration(hours: 2),
          ),
          flexibilityMinutes: 15,
          maxDetourKm: 5,
          rideType: RideType.car,
          isRecurring: false,
        ),
      );

      final ranked = await endpoints.rideMatch.findMatches(
        riderSession,
        request.id!,
      );
      expect(ranked, isNotEmpty);
      expect(ranked, everyElement(isA<MatchResult>()));
      expect(ranked.length, lessThanOrEqualTo(3));
      expect(
        ranked.map((match) => match.score).toList(),
        orderedEquals(
          ranked.map((match) => match.score).toList()
            ..sort((a, b) => b.compareTo(a)),
        ),
      );

      final chosen = ranked.first;
      final confirmed = await endpoints.rideMatch.confirmRide(
        riderSession,
        request.id!,
        chosen.candidateId,
      );
      expect(confirmed.status, 'confirmed');
      expect(confirmed.matchedRequestId, chosen.candidateId);

      final backup = await endpoints.rideMatch.cancelPartner(
        riderSession,
        request.id!,
      );
      expect(backup, isNotEmpty);
      expect(backup.first.candidateId, isNot(chosen.candidateId));
      expect(backup.every((match) => match.eligible), isTrue);

      final myRequests = await endpoints.rideMatch.listMyRequests(riderSession);
      expect(myRequests, hasLength(1));
      expect(myRequests.single.ownerUserId, 'ride-match-test-rider');
      expect(myRequests.single.status, 'open');
      expect(
        myRequests.single.excludedRequestIds,
        contains(chosen.candidateId),
      );

      final demoSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          'linq-smartmatch-demo',
          {},
        ),
      );
      final nextChoice = backup.first;
      final demoRidesBefore = await endpoints.rideMatch.listMyRequests(
        demoSession,
      );
      final partnerBefore = demoRidesBefore.firstWhere(
        (ride) => ride.id == nextChoice.candidateId,
      );
      await endpoints.rideMatch.confirmRide(
        riderSession,
        request.id!,
        nextChoice.candidateId,
      );
      final safeAlternatives = await endpoints.rideMatch.cancelMatch(
        riderSession,
        request.id!,
      );
      expect(safeAlternatives, isNotEmpty);
      expect(safeAlternatives.first.candidateId, isNot(nextChoice.candidateId));

      final demoRidesAfter = await endpoints.rideMatch.listMyRequests(
        demoSession,
      );
      final partnerAfter = demoRidesAfter.firstWhere(
        (ride) => ride.id == nextChoice.candidateId,
      );
      expect(partnerAfter.status, 'open');
      expect(partnerAfter.matchedRequestId, isNull);
      expect(partnerAfter.excludedRequestIds, contains(request.id));
      expect(partnerAfter.cancelledRides, partnerBefore.cancelledRides);
    });

    test('does not return another user’s requests', () async {
      final firstUser = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          'first-user',
          {},
        ),
      );
      final secondUser = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          'second-user',
          {},
        ),
      );

      RideRequestDraft draft(String name) => RideRequestDraft(
        userName: name,
        pickupName: 'Ameerpet',
        destinationName: 'Gachibowli',
        pickupLat: 17.4375,
        pickupLng: 78.4483,
        destinationLat: 17.4401,
        destinationLng: 78.3489,
        departureTime: DateTime.now().toUtc().add(const Duration(hours: 3)),
        flexibilityMinutes: 15,
        maxDetourKm: 5,
        rideType: RideType.car,
        isRecurring: false,
      );

      await endpoints.rideMatch.createRequest(firstUser, draft('First'));
      await endpoints.rideMatch.createRequest(secondUser, draft('Second'));

      final visible = await endpoints.rideMatch.listMyRequests(firstUser);
      expect(visible, hasLength(1));
      expect(visible.single.userName, 'First');
    });
  });
}
