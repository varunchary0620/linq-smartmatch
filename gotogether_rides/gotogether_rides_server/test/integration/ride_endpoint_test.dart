import 'package:gotogether_rides_server/src/generated/protocol.dart';
import 'package:gotogether_rides_server/src/util/ride_constants.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

RideRequest _baseRequest({
  String userName = 'TestUser',
  String role = RideConstants.rolePassenger,
  String pickupName = 'Ameerpet Metro',
  String dropName = 'Gachibowli Wipro Circle',
  double pickupLatitude = 17.4375,
  double pickupLongitude = 78.4483,
  double dropLatitude = 17.4401,
  double dropLongitude = 78.3489,
  DateTime? departureTime,
  int flexibilityMinutes = 20,
  double maxDetourKm = 6.0,
  String rideType = RideConstants.rideTypeCar,
  bool recurring = false,
  double reliabilityScore = 10.0, // should be ignored by server
  String status = 'hacked', // should be ignored by server
}) {
  return RideRequest(
    userName: userName,
    role: role,
    pickupName: pickupName,
    dropName: dropName,
    pickupLatitude: pickupLatitude,
    pickupLongitude: pickupLongitude,
    dropLatitude: dropLatitude,
    dropLongitude: dropLongitude,
    departureTime:
        (departureTime ?? DateTime.now().add(const Duration(hours: 2))).toUtc(),
    flexibilityMinutes: flexibilityMinutes,
    maxDetourKm: maxDetourKm,
    rideType: rideType,
    recurring: recurring,
    reliabilityScore: reliabilityScore,
    status: status,
    createdAt: DateTime.utc(2000, 1, 1),
  );
}

void main() {
  withServerpod('RideEndpoint - create/get/validation', (
    sessionBuilder,
    endpoints,
  ) {
    test(
      '1. valid request can be submitted and is saved in database',
      () async {
        final saved = await endpoints.ride.createRideRequest(
          sessionBuilder,
          _baseRequest(userName: 'Rahul', role: RideConstants.rolePassenger),
        );

        expect(saved.id, isNotNull);
        expect(saved.userName, 'Rahul');
        expect(saved.status, RideConstants.statusAvailable);
        expect(
          saved.reliabilityScore,
          closeTo(88.0, 0.001),
        ); // seeded demo value
        expect(saved.createdAt.isUtc, isTrue);

        final session = sessionBuilder.build();
        final fromDb = await RideRequest.db.findById(session, saved.id!);
        expect(fromDb, isNotNull);
        expect(fromDb!.userName, 'Rahul');
        expect(fromDb.pickupName, 'Ameerpet Metro');
      },
    );

    test('2. invalid requests are rejected', () async {
      // bad latitude
      await expectLater(
        endpoints.ride.createRideRequest(
          sessionBuilder,
          _baseRequest(pickupLatitude: 999),
        ),
        throwsA(isA<RideException>()),
      );

      // past time
      await expectLater(
        endpoints.ride.createRideRequest(
          sessionBuilder,
          _baseRequest(
            departureTime: DateTime.now().subtract(const Duration(hours: 2)),
          ),
        ),
        throwsA(isA<RideException>()),
      );

      // bad ride type
      await expectLater(
        endpoints.ride.createRideRequest(
          sessionBuilder,
          _baseRequest(rideType: 'plane'),
        ),
        throwsA(isA<RideException>()),
      );
    });

    test('3. client cannot set its own reliabilityScore or status', () async {
      final saved = await endpoints.ride.createRideRequest(
        sessionBuilder,
        _baseRequest(
          userName: 'NewUserNoHistory',
          reliabilityScore: 1.0,
          status: 'confirmed',
        ),
      );

      expect(saved.status, RideConstants.statusAvailable);
      // No history + no seeded value => default 80.0, NOT the client-supplied 1.0
      expect(
        saved.reliabilityScore,
        closeTo(RideConstants.defaultReliabilityScore, 0.001),
      );
    });

    test(
      '4. saved requests can be retrieved, filtered and paginated',
      () async {
        final baseTime = DateTime.now().add(const Duration(hours: 3)).toUtc();
        await endpoints.ride.createRideRequest(
          sessionBuilder,
          _baseRequest(userName: 'A', rideType: 'car', departureTime: baseTime),
        );
        await endpoints.ride.createRideRequest(
          sessionBuilder,
          _baseRequest(
            userName: 'B',
            rideType: 'bike',
            departureTime: baseTime.add(const Duration(minutes: 10)),
          ),
        );
        await endpoints.ride.createRideRequest(
          sessionBuilder,
          _baseRequest(
            userName: 'C',
            rideType: 'car',
            departureTime: baseTime.add(const Duration(minutes: 20)),
          ),
        );

        final cars = await endpoints.ride.getAvailableRideRequests(
          sessionBuilder,
          rideType: 'car',
          limit: 10,
          offset: 0,
        );
        expect(cars.every((r) => r.rideType == 'car'), isTrue);
        expect(
          cars.every((r) => r.status == RideConstants.statusAvailable),
          isTrue,
        );

        final page1 = await endpoints.ride.getAvailableRideRequests(
          sessionBuilder,
          limit: 1,
          offset: 0,
        );
        final page2 = await endpoints.ride.getAvailableRideRequests(
          sessionBuilder,
          limit: 1,
          offset: 1,
        );
        expect(page1.length, 1);
        expect(page2.length, 1);
        expect(page1.first.id, isNot(page2.first.id));
        // ordered by departureTime
        expect(
          page1.first.departureTime.isBefore(page2.first.departureTime) ||
              page1.first.departureTime.isAtSameMomentAs(
                page2.first.departureTime,
              ),
          isTrue,
        );
      },
    );
  });
}
