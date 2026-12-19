import 'match_result.dart';
import 'ride_request.dart';

/// Demo/sample data for Member 3 to build UI before the server exists, and for
/// quick contract checks. Coordinates are realistic Hyderabad (Ameerpet /
/// SR Nagar / Kukatpally -> Gachibowli corridor).
///
/// Times are fixed UTC instants for determinism.
class SampleData {
  SampleData._();

  static final DateTime demoMorning =
      DateTime.utc(2026, 6, 15, 3, 0, 0); // 08:30 IST
  static final DateTime createdAt = DateTime.utc(2026, 6, 14, 18, 0, 0);

  // --- Demo users / requests ---

  static final RideRequest rahulPassenger = RideRequest(
    id: 1,
    userName: 'Rahul',
    role: 'passenger',
    pickupName: 'Ameerpet Metro',
    dropName: 'Gachibowli Wipro Circle',
    pickupLatitude: 17.4375,
    pickupLongitude: 78.4483,
    dropLatitude: 17.4401,
    dropLongitude: 78.3489,
    departureTime: demoMorning, // 08:30 IST
    flexibilityMinutes: 20,
    maxDetourKm: 6.0,
    rideType: 'car',
    recurring: true,
    reliabilityScore: 88.0,
    status: 'available',
    createdAt: createdAt,
  );

  static final RideRequest kiranDriver = RideRequest(
    id: 2,
    userName: 'Kiran',
    role: 'driver',
    pickupName: 'SR Nagar',
    dropName: 'Gachibowli DLF',
    pickupLatitude: 17.4432,
    pickupLongitude: 78.4431,
    dropLatitude: 17.4474,
    dropLongitude: 78.3562,
    departureTime: DateTime.utc(2026, 6, 15, 3, 15, 0), // 08:45 IST
    flexibilityMinutes: 15,
    maxDetourKm: 5.0,
    rideType: 'car',
    recurring: true,
    reliabilityScore: 92.0,
    status: 'available',
    createdAt: createdAt,
  );

  static final RideRequest arjunDriver = RideRequest(
    id: 3,
    userName: 'Arjun',
    role: 'driver',
    pickupName: 'Kukatpally KPHB',
    dropName: 'Gachibowli Financial District',
    pickupLatitude: 17.4948,
    pickupLongitude: 78.3996,
    dropLatitude: 17.4239,
    dropLongitude: 78.3398,
    departureTime: demoMorning, // 08:30 IST
    flexibilityMinutes: 15,
    maxDetourKm: 7.0,
    rideType: 'car',
    recurring: false,
    reliabilityScore: 84.0,
    status: 'available',
    createdAt: createdAt,
  );

  static final RideRequest meeraDriver = RideRequest(
    id: 4,
    userName: 'Meera',
    role: 'driver',
    pickupName: 'Ameerpet Big Bazaar',
    dropName: 'Gachibowli Nanakramguda',
    pickupLatitude: 17.4358,
    pickupLongitude: 78.4458,
    dropLatitude: 17.4203,
    dropLongitude: 78.3455,
    departureTime: DateTime.utc(2026, 6, 15, 3, 10, 0), // 08:40 IST
    flexibilityMinutes: 20,
    maxDetourKm: 4.0,
    rideType: 'car',
    recurring: true,
    reliabilityScore: 95.0,
    status: 'available',
    createdAt: createdAt,
  );

  static final RideRequest sanaDriver = RideRequest(
    id: 5,
    userName: 'Sana',
    role: 'driver',
    pickupName: 'Begumpet',
    dropName: 'Gachibowli Infosys',
    pickupLatitude: 17.4435,
    pickupLongitude: 78.4747,
    dropLatitude: 17.4321,
    dropLongitude: 78.3629,
    departureTime: DateTime.utc(2026, 6, 15, 2, 50, 0), // 08:20 IST
    flexibilityMinutes: 15,
    maxDetourKm: 5.0,
    rideType: 'car',
    recurring: false,
    reliabilityScore: 79.0,
    status: 'available',
    createdAt: createdAt,
  );

  static final RideRequest vikramDriver = RideRequest(
    id: 6,
    userName: 'Vikram',
    role: 'driver',
    pickupName: 'Panjagutta',
    dropName: 'Raidurg',
    pickupLatitude: 17.4243,
    pickupLongitude: 78.4507,
    dropLatitude: 17.4167,
    dropLongitude: 78.3770,
    departureTime: DateTime.utc(2026, 6, 15, 3, 20, 0), // 08:50 IST
    flexibilityMinutes: 10,
    maxDetourKm: 4.0,
    rideType: 'car',
    recurring: false,
    reliabilityScore: 73.0,
    status: 'available',
    createdAt: createdAt,
  );

  // --- Incompatible examples (should be hard-rejected by matching) ---

  static final RideRequest incompatibleWrongDirection = RideRequest(
    id: 101,
    userName: 'INCOMPATIBLE_WrongDirection',
    role: 'driver',
    pickupName: 'Secunderabad',
    dropName: 'Uppal',
    pickupLatitude: 17.4399,
    pickupLongitude: 78.4983,
    dropLatitude: 17.4054,
    dropLongitude: 78.5591,
    departureTime: demoMorning,
    flexibilityMinutes: 15,
    maxDetourKm: 5.0,
    rideType: 'car',
    recurring: false,
    reliabilityScore: 90.0,
    status: 'available',
    createdAt: createdAt,
  );

  static final RideRequest incompatibleWrongTime = RideRequest(
    id: 102,
    userName: 'INCOMPATIBLE_WrongTime',
    role: 'driver',
    pickupName: 'Ameerpet',
    dropName: 'Gachibowli',
    pickupLatitude: 17.4375,
    pickupLongitude: 78.4483,
    dropLatitude: 17.4401,
    dropLongitude: 78.3489,
    departureTime: DateTime.utc(2026, 6, 15, 10, 0, 0), // 15:30 IST, far off
    flexibilityMinutes: 10,
    maxDetourKm: 5.0,
    rideType: 'car',
    recurring: false,
    reliabilityScore: 90.0,
    status: 'available',
    createdAt: createdAt,
  );

  static final RideRequest incompatibleBikeVsCar = RideRequest(
    id: 103,
    userName: 'INCOMPATIBLE_BikeVsCar',
    role: 'driver',
    pickupName: 'SR Nagar',
    dropName: 'Gachibowli',
    pickupLatitude: 17.4432,
    pickupLongitude: 78.4431,
    dropLatitude: 17.4401,
    dropLongitude: 78.3489,
    departureTime: demoMorning,
    flexibilityMinutes: 15,
    maxDetourKm: 5.0,
    rideType: 'bike',
    recurring: false,
    reliabilityScore: 90.0,
    status: 'available',
    createdAt: createdAt,
  );

  /// Candidates that should be considered compatible for Rahul's request.
  static final List<RideRequest> compatibleCandidates = [
    kiranDriver,
    arjunDriver,
    meeraDriver,
    sanaDriver,
    vikramDriver,
  ];

  static final List<RideRequest> incompatibleCandidates = [
    incompatibleWrongDirection,
    incompatibleWrongTime,
    incompatibleBikeVsCar,
  ];

  /// Ready-made mock MatchResult objects (Member 3 can render these directly).
  /// Scores are illustrative and match the contract's meaning; the real engine
  /// (Member 2 / stub) computes actual values.
  static final List<MatchResult> mockTop3ForRahul = [
    MatchResult(
      candidate: kiranDriver,
      compatibilityScore: 90.7,
      routeScore: 94.0,
      timeScore: 88.0,
      detourScore: 90.0,
      reliabilityScore: 92.0,
      estimatedDetourKm: 1.2,
      routeLabel: 'High',
    ),
    MatchResult(
      candidate: meeraDriver,
      compatibilityScore: 88.9,
      routeScore: 96.0,
      timeScore: 84.0,
      detourScore: 92.0,
      reliabilityScore: 95.0,
      estimatedDetourKm: 0.8,
      routeLabel: 'High',
    ),
    MatchResult(
      candidate: arjunDriver,
      compatibilityScore: 84.2,
      routeScore: 85.0,
      timeScore: 100.0,
      detourScore: 75.0,
      reliabilityScore: 84.0,
      estimatedDetourKm: 2.6,
      routeLabel: 'Good',
    ),
  ];

  /// Backup recommendation after Kiran (top match) cancels.
  static final List<MatchResult> mockBackupAfterKiranCancels = [
    mockTop3ForRahul[1], // Meera
    mockTop3ForRahul[2], // Arjun
    MatchResult(
      candidate: sanaDriver,
      compatibilityScore: 78.5,
      routeScore: 80.0,
      timeScore: 82.0,
      detourScore: 74.0,
      reliabilityScore: 79.0,
      estimatedDetourKm: 3.1,
      routeLabel: 'Good',
    ),
  ];
}
