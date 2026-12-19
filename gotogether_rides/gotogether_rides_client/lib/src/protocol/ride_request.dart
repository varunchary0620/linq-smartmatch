/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// A ride request submitted by a driver or passenger.
abstract class RideRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideRequest._({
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

  factory RideRequest({
    int? id,
    required String userName,
    required String role,
    required String pickupName,
    required String dropName,
    required double pickupLatitude,
    required double pickupLongitude,
    required double dropLatitude,
    required double dropLongitude,
    required DateTime departureTime,
    required int flexibilityMinutes,
    required double maxDetourKm,
    required String rideType,
    required bool recurring,
    required double reliabilityScore,
    required String status,
    required DateTime createdAt,
  }) = _RideRequestImpl;

  factory RideRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideRequest(
      id: jsonSerialization['id'] as int?,
      userName: jsonSerialization['userName'] as String,
      role: jsonSerialization['role'] as String,
      pickupName: jsonSerialization['pickupName'] as String,
      dropName: jsonSerialization['dropName'] as String,
      pickupLatitude: (jsonSerialization['pickupLatitude'] as num).toDouble(),
      pickupLongitude: (jsonSerialization['pickupLongitude'] as num).toDouble(),
      dropLatitude: (jsonSerialization['dropLatitude'] as num).toDouble(),
      dropLongitude: (jsonSerialization['dropLongitude'] as num).toDouble(),
      departureTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['departureTime'],
      ),
      flexibilityMinutes: jsonSerialization['flexibilityMinutes'] as int,
      maxDetourKm: (jsonSerialization['maxDetourKm'] as num).toDouble(),
      rideType: jsonSerialization['rideType'] as String,
      recurring: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['recurring'],
      ),
      reliabilityScore: (jsonSerialization['reliabilityScore'] as num)
          .toDouble(),
      status: jsonSerialization['status'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Display name of the user who submitted the request.
  String userName;

  /// "driver" or "passenger".
  String role;

  /// Human-readable pickup label.
  String pickupName;

  /// Human-readable drop label.
  String dropName;

  /// Pickup latitude in degrees.
  double pickupLatitude;

  /// Pickup longitude in degrees.
  double pickupLongitude;

  /// Drop latitude in degrees.
  double dropLatitude;

  /// Drop longitude in degrees.
  double dropLongitude;

  /// Desired departure time (UTC).
  DateTime departureTime;

  /// Flexibility around departure time, in minutes.
  int flexibilityMinutes;

  /// Maximum acceptable detour, in kilometers.
  double maxDetourKm;

  /// "car" or "bike".
  String rideType;

  /// Whether this is a recurring commute.
  bool recurring;

  /// Reliability score 0-100. Server-set only; never trusted from client.
  double reliabilityScore;

  /// "available" | "confirmed" | "cancelled".
  String status;

  /// Server-set creation timestamp (UTC).
  DateTime createdAt;

  /// Returns a shallow copy of this [RideRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideRequest',
      if (id != null) 'id': id,
      'userName': userName,
      'role': role,
      'pickupName': pickupName,
      'dropName': dropName,
      'pickupLatitude': pickupLatitude,
      'pickupLongitude': pickupLongitude,
      'dropLatitude': dropLatitude,
      'dropLongitude': dropLongitude,
      'departureTime': departureTime.toJson(),
      'flexibilityMinutes': flexibilityMinutes,
      'maxDetourKm': maxDetourKm,
      'rideType': rideType,
      'recurring': recurring,
      'reliabilityScore': reliabilityScore,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideRequest',
      if (id != null) 'id': id,
      'userName': userName,
      'role': role,
      'pickupName': pickupName,
      'dropName': dropName,
      'pickupLatitude': pickupLatitude,
      'pickupLongitude': pickupLongitude,
      'dropLatitude': dropLatitude,
      'dropLongitude': dropLongitude,
      'departureTime': departureTime.toJson(),
      'flexibilityMinutes': flexibilityMinutes,
      'maxDetourKm': maxDetourKm,
      'rideType': rideType,
      'recurring': recurring,
      'reliabilityScore': reliabilityScore,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideRequestImpl extends RideRequest {
  _RideRequestImpl({
    int? id,
    required String userName,
    required String role,
    required String pickupName,
    required String dropName,
    required double pickupLatitude,
    required double pickupLongitude,
    required double dropLatitude,
    required double dropLongitude,
    required DateTime departureTime,
    required int flexibilityMinutes,
    required double maxDetourKm,
    required String rideType,
    required bool recurring,
    required double reliabilityScore,
    required String status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userName: userName,
         role: role,
         pickupName: pickupName,
         dropName: dropName,
         pickupLatitude: pickupLatitude,
         pickupLongitude: pickupLongitude,
         dropLatitude: dropLatitude,
         dropLongitude: dropLongitude,
         departureTime: departureTime,
         flexibilityMinutes: flexibilityMinutes,
         maxDetourKm: maxDetourKm,
         rideType: rideType,
         recurring: recurring,
         reliabilityScore: reliabilityScore,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideRequest copyWith({
    Object? id = _Undefined,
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
      id: id is int? ? id : this.id,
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
}
