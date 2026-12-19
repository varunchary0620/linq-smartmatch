/// Plain Dart mirror of the Serverpod RideRequest model.
///
/// SOURCE OF TRUTH: the Serverpod `.spy.yaml` model in
/// `gotogether_rides_server/lib/src/models/ride_request.spy.yaml`.
/// This mirror must keep the same field names and types.
///
/// Units: distances in km, durations in minutes, DateTime in UTC.
class RideRequest {
  /// Serverpod table id (null before the row is inserted).
  final int? id;

  final String userName;

  /// Allowed: "driver" | "passenger"
  final String role;

  final String pickupName;
  final String dropName;

  final double pickupLatitude;
  final double pickupLongitude;
  final double dropLatitude;
  final double dropLongitude;

  /// UTC.
  final DateTime departureTime;

  /// Minutes.
  final int flexibilityMinutes;

  /// Kilometers.
  final double maxDetourKm;

  /// Allowed: "car" | "bike"
  final String rideType;

  final bool recurring;

  /// 0-100. Set by the server only; clients must not supply a trusted value.
  final double reliabilityScore;

  /// Allowed: "available" | "confirmed" | "cancelled"
  final String status;

  /// UTC. Set by the server.
  final DateTime createdAt;

  const RideRequest({
    this.id,
    required this.userName,
    required this.role,
    required this.pickupName,
    required this.dropName,
    required this.pickupLatitude,
    required this.pickupLongitude,
    required this.dropLatitude,
    required this.dropLongitude,
    required this.departureTime,
    required this.flexibilityMinutes,
    required this.maxDetourKm,
    required this.rideType,
    required this.recurring,
    required this.reliabilityScore,
    required this.status,
    required this.createdAt,
  });

  RideRequest copyWith({
    int? id,
    String? userName,
    String? role,
    String? pickupName,
    String? dropName,
    double? pickupLatitude,
    double? pickupLongitude,
    double? dropLatitude,
    double? dropLongitude,
    DateTime? departureTime,
    int? flexibilityMinutes,
    double? maxDetourKm,
    String? rideType,
    bool? recurring,
    double? reliabilityScore,
    String? status,
    DateTime? createdAt,
  }) {
    return RideRequest(
      id: id ?? this.id,
      userName: userName ?? this.userName,
      role: role ?? this.role,
      pickupName: pickupName ?? this.pickupName,
      dropName: dropName ?? this.dropName,
      pickupLatitude: pickupLatitude ?? this.pickupLatitude,
      pickupLongitude: pickupLongitude ?? this.pickupLongitude,
      dropLatitude: dropLatitude ?? this.dropLatitude,
      dropLongitude: dropLongitude ?? this.dropLongitude,
      departureTime: departureTime ?? this.departureTime,
      flexibilityMinutes: flexibilityMinutes ?? this.flexibilityMinutes,
      maxDetourKm: maxDetourKm ?? this.maxDetourKm,
      rideType: rideType ?? this.rideType,
      recurring: recurring ?? this.recurring,
      reliabilityScore: reliabilityScore ?? this.reliabilityScore,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, Object?> toJson() => {
        'id': id,
        'userName': userName,
        'role': role,
        'pickupName': pickupName,
        'dropName': dropName,
        'pickupLatitude': pickupLatitude,
        'pickupLongitude': pickupLongitude,
        'dropLatitude': dropLatitude,
        'dropLongitude': dropLongitude,
        'departureTime': departureTime.toUtc().toIso8601String(),
        'flexibilityMinutes': flexibilityMinutes,
        'maxDetourKm': maxDetourKm,
        'rideType': rideType,
        'recurring': recurring,
        'reliabilityScore': reliabilityScore,
        'status': status,
        'createdAt': createdAt.toUtc().toIso8601String(),
      };

  factory RideRequest.fromJson(Map<String, Object?> json) {
    return RideRequest(
      id: json['id'] as int?,
      userName: json['userName'] as String,
      role: json['role'] as String,
      pickupName: json['pickupName'] as String,
      dropName: json['dropName'] as String,
      pickupLatitude: (json['pickupLatitude'] as num).toDouble(),
      pickupLongitude: (json['pickupLongitude'] as num).toDouble(),
      dropLatitude: (json['dropLatitude'] as num).toDouble(),
      dropLongitude: (json['dropLongitude'] as num).toDouble(),
      departureTime: DateTime.parse(json['departureTime'] as String).toUtc(),
      flexibilityMinutes: json['flexibilityMinutes'] as int,
      maxDetourKm: (json['maxDetourKm'] as num).toDouble(),
      rideType: json['rideType'] as String,
      recurring: json['recurring'] as bool,
      reliabilityScore: (json['reliabilityScore'] as num).toDouble(),
      status: json['status'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String).toUtc(),
    );
  }
}
