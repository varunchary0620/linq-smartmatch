import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../util/ride_constants.dart';

/// Idempotent demo seed for the LinQ SmartMatch jury demo.
/// Safe to run multiple times (clears prior demo rows by known demo usernames).
class DemoSeed {
  DemoSeed._();

  static const List<String> demoUserNames = [
    'Rahul',
    'Kiran',
    'Arjun',
    'Meera',
    'Sana',
    'Vikram',
    'INCOMPATIBLE_WrongDirection',
    'INCOMPATIBLE_WrongTime',
    'INCOMPATIBLE_BikeVsCar',
  ];

  static Future<void> seed(Session session) async {
    // Idempotency: remove previous demo rows (confirmations first via FK-like ids).
    final existing = await RideRequest.db.find(
      session,
      where: (t) => t.userName.inSet(demoUserNames.toSet()),
    );
    if (existing.isNotEmpty) {
      final ids = existing.map((r) => r.id!).toSet();
      // Delete confirmations referencing these request ids.
      final confirmations = await RideConfirmation.db.find(session);
      for (final c in confirmations) {
        if (ids.contains(c.passengerRequestId) ||
            ids.contains(c.driverRequestId)) {
          await RideConfirmation.db.deleteRow(session, c);
        }
      }
      for (final r in existing) {
        await RideRequest.db.deleteRow(session, r);
      }
      session.log('DemoSeed: cleared  existing demo requests.');
    }

    final createdAt = DateTime.utc(2026, 6, 14, 18, 0, 0);
    final morning830 = DateTime.utc(2026, 6, 15, 3, 0, 0); // 08:30 IST

    RideRequest req({
      required String userName,
      required String role,
      required String pickupName,
      required String dropName,
      required double pickupLat,
      required double pickupLng,
      required double dropLat,
      required double dropLng,
      required DateTime departureTime,
      required int flexibilityMinutes,
      required double maxDetourKm,
      required String rideType,
      required bool recurring,
      required double reliability,
    }) {
      return RideRequest(
        userName: userName,
        role: role,
        pickupName: pickupName,
        dropName: dropName,
        pickupLatitude: pickupLat,
        pickupLongitude: pickupLng,
        dropLatitude: dropLat,
        dropLongitude: dropLng,
        departureTime: departureTime,
        flexibilityMinutes: flexibilityMinutes,
        maxDetourKm: maxDetourKm,
        rideType: rideType,
        recurring: recurring,
        reliabilityScore: reliability,
        status: RideConstants.statusAvailable,
        createdAt: createdAt,
      );
    }

    final rows = <RideRequest>[
      // Passenger (Scenario A): Rahul, Ameerpet -> Gachibowli, 08:30
      req(
        userName: 'Rahul',
        role: RideConstants.rolePassenger,
        pickupName: 'Ameerpet Metro',
        dropName: 'Gachibowli Wipro Circle',
        pickupLat: 17.4375,
        pickupLng: 78.4483,
        dropLat: 17.4401,
        dropLng: 78.3489,
        departureTime: morning830,
        flexibilityMinutes: 20,
        maxDetourKm: 6.0,
        rideType: RideConstants.rideTypeCar,
        recurring: true,
        reliability: 88.0,
      ),
      // 5 compatible drivers
      req(
        userName: 'Kiran',
        role: RideConstants.roleDriver,
        pickupName: 'SR Nagar',
        dropName: 'Gachibowli DLF',
        pickupLat: 17.4432,
        pickupLng: 78.4431,
        dropLat: 17.4474,
        dropLng: 78.3562,
        departureTime: DateTime.utc(2026, 6, 15, 3, 15, 0), // 08:45 IST
        flexibilityMinutes: 15,
        maxDetourKm: 5.0,
        rideType: RideConstants.rideTypeCar,
        recurring: true,
        reliability: 92.0,
      ),
      req(
        userName: 'Arjun',
        role: RideConstants.roleDriver,
        pickupName: 'Kukatpally KPHB',
        dropName: 'Gachibowli Financial District',
        pickupLat: 17.4948,
        pickupLng: 78.3996,
        dropLat: 17.4239,
        dropLng: 78.3398,
        departureTime: morning830, // 08:30 IST
        flexibilityMinutes: 15,
        maxDetourKm: 7.0,
        rideType: RideConstants.rideTypeCar,
        recurring: false,
        reliability: 84.0,
      ),
      req(
        userName: 'Meera',
        role: RideConstants.roleDriver,
        pickupName: 'Ameerpet Big Bazaar',
        dropName: 'Gachibowli Nanakramguda',
        pickupLat: 17.4358,
        pickupLng: 78.4458,
        dropLat: 17.4203,
        dropLng: 78.3455,
        departureTime: DateTime.utc(2026, 6, 15, 3, 10, 0), // 08:40 IST
        flexibilityMinutes: 20,
        maxDetourKm: 4.0,
        rideType: RideConstants.rideTypeCar,
        recurring: true,
        reliability: 95.0,
      ),
      req(
        userName: 'Sana',
        role: RideConstants.roleDriver,
        pickupName: 'Begumpet',
        dropName: 'Gachibowli Infosys',
        pickupLat: 17.4435,
        pickupLng: 78.4747,
        dropLat: 17.4321,
        dropLng: 78.3629,
        departureTime: DateTime.utc(2026, 6, 15, 2, 50, 0), // 08:20 IST
        flexibilityMinutes: 15,
        maxDetourKm: 5.0,
        rideType: RideConstants.rideTypeCar,
        recurring: false,
        reliability: 79.0,
      ),
      req(
        userName: 'Vikram',
        role: RideConstants.roleDriver,
        pickupName: 'Panjagutta',
        dropName: 'Raidurg',
        pickupLat: 17.4243,
        pickupLng: 78.4507,
        dropLat: 17.4167,
        dropLng: 78.3770,
        departureTime: DateTime.utc(2026, 6, 15, 3, 20, 0), // 08:50 IST
        flexibilityMinutes: 10,
        maxDetourKm: 4.0,
        rideType: RideConstants.rideTypeCar,
        recurring: false,
        reliability: 73.0,
      ),
      // 2+ clearly incompatible (marked INCOMPATIBLE_)
      req(
        userName: 'INCOMPATIBLE_WrongDirection',
        role: RideConstants.roleDriver,
        pickupName: 'Secunderabad',
        dropName: 'Uppal (opposite direction)',
        pickupLat: 17.4399,
        pickupLng: 78.4983,
        dropLat: 17.4054,
        dropLng: 78.5591,
        departureTime: morning830,
        flexibilityMinutes: 15,
        maxDetourKm: 5.0,
        rideType: RideConstants.rideTypeCar,
        recurring: false,
        reliability: 90.0,
      ),
      req(
        userName: 'INCOMPATIBLE_WrongTime',
        role: RideConstants.roleDriver,
        pickupName: 'Ameerpet',
        dropName: 'Gachibowli',
        pickupLat: 17.4375,
        pickupLng: 78.4483,
        dropLat: 17.4401,
        dropLng: 78.3489,
        departureTime: DateTime.utc(
          2026,
          6,
          15,
          10,
          0,
          0,
        ), // 15:30 IST, far off
        flexibilityMinutes: 10,
        maxDetourKm: 5.0,
        rideType: RideConstants.rideTypeCar,
        recurring: false,
        reliability: 90.0,
      ),
      req(
        userName: 'INCOMPATIBLE_BikeVsCar',
        role: RideConstants.roleDriver,
        pickupName: 'SR Nagar',
        dropName: 'Gachibowli',
        pickupLat: 17.4432,
        pickupLng: 78.4431,
        dropLat: 17.4401,
        dropLng: 78.3489,
        departureTime: morning830,
        flexibilityMinutes: 15,
        maxDetourKm: 5.0,
        rideType: RideConstants.rideTypeBike, // bike vs car
        recurring: false,
        reliability: 90.0,
      ),
    ];

    for (final row in rows) {
      await RideRequest.db.insertRow(session, row);
    }

    session.log('DemoSeed: inserted  demo ride requests.');
  }
}
