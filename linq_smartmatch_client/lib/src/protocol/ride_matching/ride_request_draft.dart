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
import '../ride_matching/ride_type.dart' as _i22gloro;

abstract class RideRequestDraft
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideRequestDraft._({
    required this.userName,
    required this.pickupName,
    required this.destinationName,
    required this.pickupLat,
    required this.pickupLng,
    required this.destinationLat,
    required this.destinationLng,
    required this.departureTime,
    required this.flexibilityMinutes,
    required this.maxDetourKm,
    required this.rideType,
    required this.isRecurring,
  });

  factory RideRequestDraft({
    required String userName,
    required String pickupName,
    required String destinationName,
    required double pickupLat,
    required double pickupLng,
    required double destinationLat,
    required double destinationLng,
    required DateTime departureTime,
    required int flexibilityMinutes,
    required double maxDetourKm,
    required _i22gloro.RideType rideType,
    required bool isRecurring,
  }) = _RideRequestDraftImpl;

  factory RideRequestDraft.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideRequestDraft(
      userName: jsonSerialization['userName'] as String,
      pickupName: jsonSerialization['pickupName'] as String,
      destinationName: jsonSerialization['destinationName'] as String,
      pickupLat: (jsonSerialization['pickupLat'] as num).toDouble(),
      pickupLng: (jsonSerialization['pickupLng'] as num).toDouble(),
      destinationLat: (jsonSerialization['destinationLat'] as num).toDouble(),
      destinationLng: (jsonSerialization['destinationLng'] as num).toDouble(),
      departureTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['departureTime'],
      ),
      flexibilityMinutes: jsonSerialization['flexibilityMinutes'] as int,
      maxDetourKm: (jsonSerialization['maxDetourKm'] as num).toDouble(),
      rideType: _i22gloro.RideType.fromJson(
        (jsonSerialization['rideType'] as String),
      ),
      isRecurring: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isRecurring'],
      ),
    );
  }

  String userName;

  String pickupName;

  String destinationName;

  double pickupLat;

  double pickupLng;

  double destinationLat;

  double destinationLng;

  DateTime departureTime;

  int flexibilityMinutes;

  double maxDetourKm;

  _i22gloro.RideType rideType;

  bool isRecurring;

  /// Returns a shallow copy of this [RideRequestDraft]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideRequestDraft copyWith({
    String? userName,
    String? pickupName,
    String? destinationName,
    double? pickupLat,
    double? pickupLng,
    double? destinationLat,
    double? destinationLng,
    DateTime? departureTime,
    int? flexibilityMinutes,
    double? maxDetourKm,
    _i22gloro.RideType? rideType,
    bool? isRecurring,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideRequestDraft',
      'userName': userName,
      'pickupName': pickupName,
      'destinationName': destinationName,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
      'departureTime': departureTime.toJson(),
      'flexibilityMinutes': flexibilityMinutes,
      'maxDetourKm': maxDetourKm,
      'rideType': rideType.toJson(),
      'isRecurring': isRecurring,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideRequestDraft',
      'userName': userName,
      'pickupName': pickupName,
      'destinationName': destinationName,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
      'departureTime': departureTime.toJson(),
      'flexibilityMinutes': flexibilityMinutes,
      'maxDetourKm': maxDetourKm,
      'rideType': rideType.toJson(),
      'isRecurring': isRecurring,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RideRequestDraftImpl extends RideRequestDraft {
  _RideRequestDraftImpl({
    required String userName,
    required String pickupName,
    required String destinationName,
    required double pickupLat,
    required double pickupLng,
    required double destinationLat,
    required double destinationLng,
    required DateTime departureTime,
    required int flexibilityMinutes,
    required double maxDetourKm,
    required _i22gloro.RideType rideType,
    required bool isRecurring,
  }) : super._(
         userName: userName,
         pickupName: pickupName,
         destinationName: destinationName,
         pickupLat: pickupLat,
         pickupLng: pickupLng,
         destinationLat: destinationLat,
         destinationLng: destinationLng,
         departureTime: departureTime,
         flexibilityMinutes: flexibilityMinutes,
         maxDetourKm: maxDetourKm,
         rideType: rideType,
         isRecurring: isRecurring,
       );

  /// Returns a shallow copy of this [RideRequestDraft]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideRequestDraft copyWith({
    String? userName,
    String? pickupName,
    String? destinationName,
    double? pickupLat,
    double? pickupLng,
    double? destinationLat,
    double? destinationLng,
    DateTime? departureTime,
    int? flexibilityMinutes,
    double? maxDetourKm,
    _i22gloro.RideType? rideType,
    bool? isRecurring,
  }) {
    return RideRequestDraft(
      userName: userName ?? this.userName,
      pickupName: pickupName ?? this.pickupName,
      destinationName: destinationName ?? this.destinationName,
      pickupLat: pickupLat ?? this.pickupLat,
      pickupLng: pickupLng ?? this.pickupLng,
      destinationLat: destinationLat ?? this.destinationLat,
      destinationLng: destinationLng ?? this.destinationLng,
      departureTime: departureTime ?? this.departureTime,
      flexibilityMinutes: flexibilityMinutes ?? this.flexibilityMinutes,
      maxDetourKm: maxDetourKm ?? this.maxDetourKm,
      rideType: rideType ?? this.rideType,
      isRecurring: isRecurring ?? this.isRecurring,
    );
  }
}
