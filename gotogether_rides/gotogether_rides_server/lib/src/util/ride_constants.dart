/// Central constants for ride-related string values and defaults.
/// Using Strings (not enums) for DB/serialization stability across Serverpod versions.
class RideConstants {
  RideConstants._();

  // Roles
  static const String roleDriver = 'driver';
  static const String rolePassenger = 'passenger';
  static const Set<String> allowedRoles = {roleDriver, rolePassenger};

  // Ride types
  static const String rideTypeCar = 'car';
  static const String rideTypeBike = 'bike';
  static const Set<String> allowedRideTypes = {rideTypeCar, rideTypeBike};

  // Request/confirmation statuses
  static const String statusAvailable = 'available';
  static const String statusConfirmed = 'confirmed';
  static const String statusCancelled = 'cancelled';
  static const Set<String> allowedStatuses = {
    statusAvailable,
    statusConfirmed,
    statusCancelled,
  };

  // Reliability
  static const double defaultReliabilityScore = 80.0;
  static const double minReliabilityScore = 0.0;
  static const double maxReliabilityScore = 100.0;
  static const double cancelPenalty = 8.0;

  // Demo seeded reliability scores (deterministic for demo/jury).
  static const Map<String, double> seededReliability = {
    'Rahul': 88.0,
    'Kiran': 92.0,
    'Arjun': 84.0,
    'Meera': 95.0,
    'Sana': 79.0,
    'Vikram': 73.0,
    'INCOMPATIBLE_WrongDirection': 90.0,
    'INCOMPATIBLE_WrongTime': 90.0,
    'INCOMPATIBLE_BikeVsCar': 90.0,
  };
}
