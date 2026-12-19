
class RideRequest {
  final String userName;
  final String role;
  final String pickupName;
  final String dropName;
  final double? pickupLatitude;
  final double? pickupLongitude;
  final double? dropLatitude;
  final double? dropLongitude;
  final DateTime departureTime;
  final int flexibilityMinutes;
  final double maxDetourKm;
  final String rideType;
  final bool recurring;
  final int reliabilityScore;
  final String status;

  RideRequest({
    required this.userName,
    required this.role,
    required this.pickupName,
    required this.dropName,
    this.pickupLatitude,
    this.pickupLongitude,
    this.dropLatitude,
    this.dropLongitude,
    required this.departureTime,
    required this.flexibilityMinutes,
    required this.maxDetourKm,
    required this.rideType,
    required this.recurring,
    required this.reliabilityScore,
    required this.status,
  });

  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'role': role,
      'pickupName': pickupName,
      'dropName': dropName,
      'pickupLatitude': pickupLatitude,
      'pickupLongitude': pickupLongitude,
      'dropLatitude': dropLatitude,
      'dropLongitude': dropLongitude,
      'departureTime': departureTime.toIso8601String(),
      'flexibilityMinutes': flexibilityMinutes,
      'maxDetourKm': maxDetourKm,
      'rideType': rideType,
      'recurring': recurring,
      'reliabilityScore': reliabilityScore,
      'status': status,
    };
  }
}
