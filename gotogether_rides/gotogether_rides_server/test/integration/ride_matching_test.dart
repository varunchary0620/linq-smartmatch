import 'package:gotogether_rides_server/src/generated/protocol.dart';
import 'package:gotogether_rides_server/src/util/ride_constants.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

Future<RideRequest> _insert(
  TestSessionBuilder sessionBuilder, {
  required String userName,
  required String role,
  required String pickupName,
  required double pickupLat,
  required double pickupLng,
  required String dropName,
  required double dropLat,
  required double dropLng,
  required DateTime departureTime,
  int flexibilityMinutes = 20,
  double maxDetourKm = 6.0,
  String rideType = 'car',
  double reliabilityScore = 85.0,
  String status = RideConstants.statusAvailable,
}) async {
  final session = sessionBuilder.build();
  return RideRequest.db.insertRow(
    session,
    RideRequest(
      userName: userName,
      role: role,
      pickupName: pickupName,
      dropName: dropName,
      pickupLatitude: pickupLat,
      pickupLongitude: pickupLng,
      dropLatitude: dropLat,
      dropLongitude: dropLng,
      departureTime: departureTime.toUtc(),
      flexibilityMinutes: flexibilityMinutes,
      maxDetourKm: maxDetourKm,
      rideType: rideType,
      recurring: false,
      reliabilityScore: reliabilityScore,
      status: status,
      createdAt: DateTime.now().toUtc(),
    ),
  );
}

void main() {
  withServerpod('RideEndpoint - matching/confirm/cancel', (
    sessionBuilder,
    endpoints,
  ) {
    final t830 = DateTime.utc(2026, 6, 15, 3, 0, 0);

    test(
      '5. findMatches returns <=3 sorted desc and hard-rejects incompatible',
      () async {
        final rahul = await _insert(
          sessionBuilder,
          userName: 'Rahul',
          role: 'passenger',
          pickupName: 'Ameerpet',
          pickupLat: 17.4375,
          pickupLng: 78.4483,
          dropName: 'Gachibowli',
          dropLat: 17.4401,
          dropLng: 78.3489,
          departureTime: t830,
          reliabilityScore: 88,
        );

        // 5 compatible drivers
        await _insert(
          sessionBuilder,
          userName: 'Kiran',
          role: 'driver',
          pickupName: 'SR Nagar',
          pickupLat: 17.4432,
          pickupLng: 78.4431,
          dropName: 'Gachibowli DLF',
          dropLat: 17.4474,
          dropLng: 78.3562,
          departureTime: DateTime.utc(2026, 6, 15, 3, 15, 0),
          reliabilityScore: 92,
        );
        await _insert(
          sessionBuilder,
          userName: 'Arjun',
          role: 'driver',
          pickupName: 'Kukatpally',
          pickupLat: 17.4948,
          pickupLng: 78.3996,
          dropName: 'Financial District',
          dropLat: 17.4239,
          dropLng: 78.3398,
          departureTime: t830,
          maxDetourKm: 7,
          reliabilityScore: 84,
        );
        await _insert(
          sessionBuilder,
          userName: 'Meera',
          role: 'driver',
          pickupName: 'Ameerpet BB',
          pickupLat: 17.4358,
          pickupLng: 78.4458,
          dropName: 'Nanakramguda',
          dropLat: 17.4203,
          dropLng: 78.3455,
          departureTime: DateTime.utc(2026, 6, 15, 3, 10, 0),
          reliabilityScore: 95,
        );
        await _insert(
          sessionBuilder,
          userName: 'Sana',
          role: 'driver',
          pickupName: 'Begumpet',
          pickupLat: 17.4435,
          pickupLng: 78.4747,
          dropName: 'Gachibowli Infosys',
          dropLat: 17.4321,
          dropLng: 78.3629,
          departureTime: DateTime.utc(2026, 6, 15, 2, 50, 0),
          reliabilityScore: 79,
        );
        await _insert(
          sessionBuilder,
          userName: 'Vikram',
          role: 'driver',
          pickupName: 'Panjagutta',
          pickupLat: 17.4243,
          pickupLng: 78.4507,
          dropName: 'Raidurg',
          dropLat: 17.4167,
          dropLng: 78.3770,
          departureTime: DateTime.utc(2026, 6, 15, 3, 20, 0),
          flexibilityMinutes: 10,
          maxDetourKm: 4,
          reliabilityScore: 73,
        );

        // Incompatible
        await _insert(
          sessionBuilder,
          userName: 'INCOMPATIBLE_WrongDirection',
          role: 'driver',
          pickupName: 'Secunderabad',
          pickupLat: 17.4399,
          pickupLng: 78.4983,
          dropName: 'Uppal',
          dropLat: 17.4054,
          dropLng: 78.5591,
          departureTime: t830,
          reliabilityScore: 90,
        );
        await _insert(
          sessionBuilder,
          userName: 'INCOMPATIBLE_WrongTime',
          role: 'driver',
          pickupName: 'Ameerpet',
          pickupLat: 17.4375,
          pickupLng: 78.4483,
          dropName: 'Gachibowli',
          dropLat: 17.4401,
          dropLng: 78.3489,
          departureTime: DateTime.utc(2026, 6, 15, 10, 0, 0),
          flexibilityMinutes: 10,
          reliabilityScore: 90,
        );
        await _insert(
          sessionBuilder,
          userName: 'INCOMPATIBLE_BikeVsCar',
          role: 'driver',
          pickupName: 'SR Nagar',
          pickupLat: 17.4432,
          pickupLng: 78.4431,
          dropName: 'Gachibowli',
          dropLat: 17.4401,
          dropLng: 78.3489,
          departureTime: t830,
          rideType: 'bike',
          reliabilityScore: 90,
        );

        final matches = await endpoints.ride.findMatches(
          sessionBuilder,
          rahul.id!,
        );

        expect(matches.length, lessThanOrEqualTo(3));
        expect(matches.length, greaterThan(0));
        // sorted desc
        for (var i = 0; i < matches.length - 1; i++) {
          expect(
            matches[i].compatibilityScore >= matches[i + 1].compatibilityScore,
            isTrue,
          );
        }
        // no incompatible users
        final names = matches.map((m) => m.candidate.userName).toSet();
        expect(names.any((n) => n.startsWith('INCOMPATIBLE_')), isFalse);
      },
    );

    test(
      '6. status changes available -> confirmed -> cancelled and backup excludes cancelled partner',
      () async {
        final passenger = await _insert(
          sessionBuilder,
          userName: 'P1',
          role: 'passenger',
          pickupName: 'Ameerpet',
          pickupLat: 17.4375,
          pickupLng: 78.4483,
          dropName: 'Gachibowli',
          dropLat: 17.4401,
          dropLng: 78.3489,
          departureTime: t830,
          reliabilityScore: 88,
        );
        final driver1 = await _insert(
          sessionBuilder,
          userName: 'D1',
          role: 'driver',
          pickupName: 'SR Nagar',
          pickupLat: 17.4432,
          pickupLng: 78.4431,
          dropName: 'Gachibowli DLF',
          dropLat: 17.4474,
          dropLng: 78.3562,
          departureTime: DateTime.utc(2026, 6, 15, 3, 10, 0),
          reliabilityScore: 90,
        );
        await _insert(
          sessionBuilder,
          userName: 'D2',
          role: 'driver',
          pickupName: 'Ameerpet BB',
          pickupLat: 17.4358,
          pickupLng: 78.4458,
          dropName: 'Nanakramguda',
          dropLat: 17.4203,
          dropLng: 78.3455,
          departureTime: DateTime.utc(2026, 6, 15, 3, 5, 0),
          reliabilityScore: 85,
        );

        final confirm = await endpoints.ride.confirmRide(
          sessionBuilder,
          passenger.id!,
          driver1.id!,
        );
        expect(confirm.confirmation.status, RideConstants.statusConfirmed);

        final session = sessionBuilder.build();
        final pAfter = await RideRequest.db.findById(session, passenger.id!);
        final d1After = await RideRequest.db.findById(session, driver1.id!);
        expect(pAfter!.status, RideConstants.statusConfirmed);
        expect(d1After!.status, RideConstants.statusConfirmed);

        final cancel = await endpoints.ride.cancelRide(
          sessionBuilder,
          confirm.confirmation.id!,
          driver1.id!,
        );
        expect(cancel.confirmation.status, RideConstants.statusCancelled);
        expect(cancel.cancelledRequest.status, RideConstants.statusCancelled);
        expect(cancel.reopenedRequest.status, RideConstants.statusAvailable);
        // backup excludes cancelled partner
        final backupNames = cancel.backupMatches
            .map((m) => m.candidate.userName)
            .toList();
        expect(backupNames.contains('D1'), isFalse);
        expect(backupNames.contains('D2'), isTrue);
      },
    );

    test(
      '7. two concurrent confirmRide calls on same candidate: only one succeeds',
      () async {
        final passengerA = await _insert(
          sessionBuilder,
          userName: 'PA',
          role: 'passenger',
          pickupName: 'Ameerpet',
          pickupLat: 17.4375,
          pickupLng: 78.4483,
          dropName: 'Gachibowli',
          dropLat: 17.4401,
          dropLng: 78.3489,
          departureTime: t830,
          reliabilityScore: 88,
        );
        final passengerB = await _insert(
          sessionBuilder,
          userName: 'PB',
          role: 'passenger',
          pickupName: 'Ameerpet',
          pickupLat: 17.4372,
          pickupLng: 78.4480,
          dropName: 'Gachibowli',
          dropLat: 17.4400,
          dropLng: 78.3490,
          departureTime: t830,
          reliabilityScore: 87,
        );
        final driver = await _insert(
          sessionBuilder,
          userName: 'DShared',
          role: 'driver',
          pickupName: 'SR Nagar',
          pickupLat: 17.4432,
          pickupLng: 78.4431,
          dropName: 'Gachibowli DLF',
          dropLat: 17.4474,
          dropLng: 78.3562,
          departureTime: DateTime.utc(2026, 6, 15, 3, 10, 0),
          reliabilityScore: 90,
        );

        final results = await Future.wait([
          endpoints.ride
              .confirmRide(sessionBuilder, passengerA.id!, driver.id!)
              .then<Object?>((v) => v)
              .catchError((e) => e),
          endpoints.ride
              .confirmRide(sessionBuilder, passengerB.id!, driver.id!)
              .then<Object?>((v) => v)
              .catchError((e) => e),
        ]);

        final successes = results.whereType<RideConfirmResult>().toList();
        final failures = results.where((r) => r is! RideConfirmResult).toList();
        expect(successes.length, 1);
        expect(failures.length, 1);

        // driver should be confirmed exactly once
        final session = sessionBuilder.build();
        final driverAfter = await RideRequest.db.findById(session, driver.id!);
        expect(driverAfter!.status, RideConstants.statusConfirmed);
      },
    );
  });
}
