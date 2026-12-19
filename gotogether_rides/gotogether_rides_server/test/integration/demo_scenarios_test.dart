import 'package:gotogether_rides_server/src/dev/demo_seed.dart';
import 'package:gotogether_rides_server/src/generated/protocol.dart';
import 'package:gotogether_rides_server/src/util/ride_constants.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Demo scenarios (Scenario A + B)', (sessionBuilder, endpoints) {
    test(
      'demo_scenarios_test: Scenario A then Scenario B end-to-end',
      () async {
        final session = sessionBuilder.build();

        // Seed deterministic demo data (idempotent). Uses the same data as the
        // dev-only seed endpoint.
        await DemoSeed.seed(session);

        final all = await RideRequest.db.find(session);
        // 1 passenger + 5 compatible drivers + 3 incompatible = 9
        expect(all.length, 9);

        final rahul = all.firstWhere((r) => r.userName == 'Rahul');
        expect(rahul.status, RideConstants.statusAvailable);

        // ---------------- Scenario A: successful matching ----------------
        // Five compatible candidates exist (plus Rahul and 3 incompatible).
        final others = all.where((r) => r.id != rahul.id).toList();
        final compatible = others
            .where((r) => !r.userName.startsWith('INCOMPATIBLE_'))
            .toList();
        final incompatible = others
            .where((r) => r.userName.startsWith('INCOMPATIBLE_'))
            .toList();
        expect(compatible.length, 5);
        expect(incompatible.length, 3);

        final matches = await endpoints.ride.findMatches(
          sessionBuilder,
          rahul.id!,
        );

        // Evaluates the five compatible candidates and returns best three.
        expect(matches.length, 3);
        // sorted desc
        for (var i = 0; i < matches.length - 1; i++) {
          expect(
            matches[i].compatibilityScore >= matches[i + 1].compatibilityScore,
            isTrue,
            reason: 'matches must be sorted by compatibilityScore desc',
          );
        }
        // component scores and route labels present
        for (final m in matches) {
          expect(m.compatibilityScore, inInclusiveRange(0, 100));
          expect(m.routeScore, inInclusiveRange(0, 100));
          expect(m.timeScore, inInclusiveRange(0, 100));
          expect(m.detourScore, inInclusiveRange(0, 100));
          expect(m.reliabilityScore, inInclusiveRange(0, 100));
          expect(m.estimatedDetourKm, greaterThanOrEqualTo(0));
          expect(['High', 'Good', 'Moderate'], contains(m.routeLabel));
          expect(m.candidate.userName.startsWith('INCOMPATIBLE_'), isFalse);
        }

        // ---------------- Scenario B: cancellation recovery ----------------
        // Confirm top match.
        final top = matches.first;
        final confirm = await endpoints.ride.confirmRide(
          sessionBuilder,
          rahul.id!,
          top.candidate.id!,
        );

        expect(confirm.confirmation.status, RideConstants.statusConfirmed);

        final rahulAfterConfirm = await RideRequest.db.findById(
          session,
          rahul.id!,
        );
        final topAfterConfirm = await RideRequest.db.findById(
          session,
          top.candidate.id!,
        );
        expect(rahulAfterConfirm!.status, RideConstants.statusConfirmed);
        expect(topAfterConfirm!.status, RideConstants.statusConfirmed);

        // The partner cancels.
        final cancel = await endpoints.ride.cancelRide(
          sessionBuilder,
          confirm.confirmation.id!,
          top.candidate.id!, // cancelled by the matched partner (driver)
        );

        expect(cancel.confirmation.status, RideConstants.statusCancelled);
        expect(cancel.cancelledRequest.userName, top.candidate.userName);
        expect(cancel.reopenedRequest.userName, 'Rahul');
        expect(cancel.reopenedRequest.status, RideConstants.statusAvailable);

        // Backup excludes cancelled partner and returns a ranked backup.
        expect(cancel.backupMatches, isNotEmpty);
        final backupNames = cancel.backupMatches
            .map((m) => m.candidate.userName)
            .toList();
        expect(backupNames.contains(top.candidate.userName), isFalse);
        for (var i = 0; i < cancel.backupMatches.length - 1; i++) {
          expect(
            cancel.backupMatches[i].compatibilityScore >=
                cancel.backupMatches[i + 1].compatibilityScore,
            isTrue,
          );
        }

        // And the cancelled partner never appears in a fresh match either.
        final freshMatches = await endpoints.ride.findMatches(
          sessionBuilder,
          rahul.id!,
        );
        final freshNames = freshMatches
            .map((m) => m.candidate.userName)
            .toList();
        expect(freshNames.contains(top.candidate.userName), isFalse);
      },
    );
  });
}
