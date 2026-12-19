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
import 'package:linq_smartmatch_client/src/protocol/protocol.dart' as _ioc9kzm9;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../ride_matching/ride_type.dart' as _i22gloro;

abstract class RideRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideRequest._({
    this.id,
    required this.ownerUserId,
    required this.userName,
    required this.role,
    required this.pickupName,
    required this.destinationName,
    required this.dropName,
    required this.pickupLat,
    required this.pickupLng,
    required this.pickupLatitude,
    required this.pickupLongitude,
    required this.destinationLat,
    required this.destinationLng,
    required this.dropLatitude,
    required this.dropLongitude,
    required this.departureTime,
    required this.flexibilityMinutes,
    required this.maxDetourKm,
    required this.rideType,
    required this.isRecurring,
    required this.recurring,
    required this.reliabilityScore,
    required this.status,
    required this.completedRides,
    required this.cancelledRides,
    required this.noShows,
    this.matchedRequestId,
    this.confirmedPartnerId,
    this.excludedRequestIds,
  });

  factory RideRequest({
    int? id,
    required String ownerUserId,
    required String userName,
    required String role,
    required String pickupName,
    required String destinationName,
    required String dropName,
    required double pickupLat,
    required double pickupLng,
    required double pickupLatitude,
    required double pickupLongitude,
    required double destinationLat,
    required double destinationLng,
    required double dropLatitude,
    required double dropLongitude,
    required DateTime departureTime,
    required int flexibilityMinutes,
    required double maxDetourKm,
    required _i22gloro.RideType rideType,
    required bool isRecurring,
    required bool recurring,
    required double reliabilityScore,
    required String status,
    required int completedRides,
    required int cancelledRides,
    required int noShows,
    int? matchedRequestId,
    int? confirmedPartnerId,
    List<int>? excludedRequestIds,
  }) = _RideRequestImpl;

  factory RideRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideRequest(
      id: jsonSerialization['id'] as int?,
      ownerUserId: jsonSerialization['ownerUserId'] as String,
      userName: jsonSerialization['userName'] as String,
      role: jsonSerialization['role'] as String,
      pickupName: jsonSerialization['pickupName'] as String,
      destinationName: jsonSerialization['destinationName'] as String,
      dropName: jsonSerialization['dropName'] as String,
      pickupLat: (jsonSerialization['pickupLat'] as num).toDouble(),
      pickupLng: (jsonSerialization['pickupLng'] as num).toDouble(),
      pickupLatitude: (jsonSerialization['pickupLatitude'] as num).toDouble(),
      pickupLongitude: (jsonSerialization['pickupLongitude'] as num).toDouble(),
      destinationLat: (jsonSerialization['destinationLat'] as num).toDouble(),
      destinationLng: (jsonSerialization['destinationLng'] as num).toDouble(),
      dropLatitude: (jsonSerialization['dropLatitude'] as num).toDouble(),
      dropLongitude: (jsonSerialization['dropLongitude'] as num).toDouble(),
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
      recurring: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['recurring'],
      ),
      reliabilityScore: (jsonSerialization['reliabilityScore'] as num)
          .toDouble(),
      status: jsonSerialization['status'] as String,
      completedRides: jsonSerialization['completedRides'] as int,
      cancelledRides: jsonSerialization['cancelledRides'] as int,
      noShows: jsonSerialization['noShows'] as int,
      matchedRequestId: jsonSerialization['matchedRequestId'] as int?,
      confirmedPartnerId: jsonSerialization['confirmedPartnerId'] as int?,
      excludedRequestIds: jsonSerialization['excludedRequestIds'] == null
          ? null
          : _ioc9kzm9.Protocol().deserialize<List<int>>(
              jsonSerialization['excludedRequestIds'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String ownerUserId;

  String userName;

  /// "driver" or "passenger".
  String role;

  String pickupName;

  String destinationName;

  /// Canonical contract alias for destinationName.
  String dropName;

  double pickupLat;

  double pickupLng;

  /// Canonical contract aliases for pickup coordinates.
  double pickupLatitude;

  double pickupLongitude;

  double destinationLat;

  double destinationLng;

  double dropLatitude;

  double dropLongitude;

  DateTime departureTime;

  int flexibilityMinutes;

  double maxDetourKm;

  _i22gloro.RideType rideType;

  bool isRecurring;

  bool recurring;

  /// Server-set reliability score in the canonical contract.
  double reliabilityScore;

  String status;

  int completedRides;

  int cancelledRides;

  int noShows;

  int? matchedRequestId;

  int? confirmedPartnerId;

  List<int>? excludedRequestIds;

  /// Returns a shallow copy of this [RideRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideRequest copyWith({
    int? id,
    String? ownerUserId,
    String? userName,
    String? role,
    String? pickupName,
    String? destinationName,
    String? dropName,
    double? pickupLat,
    double? pickupLng,
    double? pickupLatitude,
    double? pickupLongitude,
    double? destinationLat,
    double? destinationLng,
    double? dropLatitude,
    double? dropLongitude,
    DateTime? departureTime,
    int? flexibilityMinutes,
    double? maxDetourKm,
    _i22gloro.RideType? rideType,
    bool? isRecurring,
    bool? recurring,
    double? reliabilityScore,
    String? status,
    int? completedRides,
    int? cancelledRides,
    int? noShows,
    int? matchedRequestId,
    int? confirmedPartnerId,
    List<int>? excludedRequestIds = const _isc.$UndefinedList<int>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideRequest',
      if (id != null) 'id': id,
      'ownerUserId': ownerUserId,
      'userName': userName,
      'role': role,
      'pickupName': pickupName,
      'destinationName': destinationName,
      'dropName': dropName,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'pickupLatitude': pickupLatitude,
      'pickupLongitude': pickupLongitude,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
      'dropLatitude': dropLatitude,
      'dropLongitude': dropLongitude,
      'departureTime': departureTime.toJson(),
      'flexibilityMinutes': flexibilityMinutes,
      'maxDetourKm': maxDetourKm,
      'rideType': rideType.toJson(),
      'isRecurring': isRecurring,
      'recurring': recurring,
      'reliabilityScore': reliabilityScore,
      'status': status,
      'completedRides': completedRides,
      'cancelledRides': cancelledRides,
      'noShows': noShows,
      if (matchedRequestId != null) 'matchedRequestId': matchedRequestId,
      if (confirmedPartnerId != null) 'confirmedPartnerId': confirmedPartnerId,
      if (excludedRequestIds != null)
        'excludedRequestIds': excludedRequestIds?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideRequest',
      if (id != null) 'id': id,
      'ownerUserId': ownerUserId,
      'userName': userName,
      'role': role,
      'pickupName': pickupName,
      'destinationName': destinationName,
      'dropName': dropName,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'pickupLatitude': pickupLatitude,
      'pickupLongitude': pickupLongitude,
      'destinationLat': destinationLat,
      'destinationLng': destinationLng,
      'dropLatitude': dropLatitude,
      'dropLongitude': dropLongitude,
      'departureTime': departureTime.toJson(),
      'flexibilityMinutes': flexibilityMinutes,
      'maxDetourKm': maxDetourKm,
      'rideType': rideType.toJson(),
      'isRecurring': isRecurring,
      'recurring': recurring,
      'reliabilityScore': reliabilityScore,
      'status': status,
      'completedRides': completedRides,
      'cancelledRides': cancelledRides,
      'noShows': noShows,
      if (matchedRequestId != null) 'matchedRequestId': matchedRequestId,
      if (confirmedPartnerId != null) 'confirmedPartnerId': confirmedPartnerId,
      if (excludedRequestIds != null)
        'excludedRequestIds': excludedRequestIds?.toJson(),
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
    required String ownerUserId,
    required String userName,
    required String role,
    required String pickupName,
    required String destinationName,
    required String dropName,
    required double pickupLat,
    required double pickupLng,
    required double pickupLatitude,
    required double pickupLongitude,
    required double destinationLat,
    required double destinationLng,
    required double dropLatitude,
    required double dropLongitude,
    required DateTime departureTime,
    required int flexibilityMinutes,
    required double maxDetourKm,
    required _i22gloro.RideType rideType,
    required bool isRecurring,
    required bool recurring,
    required double reliabilityScore,
    required String status,
    required int completedRides,
    required int cancelledRides,
    required int noShows,
    int? matchedRequestId,
    int? confirmedPartnerId,
    List<int>? excludedRequestIds,
  }) : super._(
         id: id,
         ownerUserId: ownerUserId,
         userName: userName,
         role: role,
         pickupName: pickupName,
         destinationName: destinationName,
         dropName: dropName,
         pickupLat: pickupLat,
         pickupLng: pickupLng,
         pickupLatitude: pickupLatitude,
         pickupLongitude: pickupLongitude,
         destinationLat: destinationLat,
         destinationLng: destinationLng,
         dropLatitude: dropLatitude,
         dropLongitude: dropLongitude,
         departureTime: departureTime,
         flexibilityMinutes: flexibilityMinutes,
         maxDetourKm: maxDetourKm,
         rideType: rideType,
         isRecurring: isRecurring,
         recurring: recurring,
         reliabilityScore: reliabilityScore,
         status: status,
         completedRides: completedRides,
         cancelledRides: cancelledRides,
         noShows: noShows,
         matchedRequestId: matchedRequestId,
         confirmedPartnerId: confirmedPartnerId,
         excludedRequestIds: excludedRequestIds,
       );

  /// Returns a shallow copy of this [RideRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideRequest copyWith({
    Object? id = _Undefined,
    String? ownerUserId,
    String? userName,
    String? role,
    String? pickupName,
    String? destinationName,
    String? dropName,
    double? pickupLat,
    double? pickupLng,
    double? pickupLatitude,
    double? pickupLongitude,
    double? destinationLat,
    double? destinationLng,
    double? dropLatitude,
    double? dropLongitude,
    DateTime? departureTime,
    int? flexibilityMinutes,
    double? maxDetourKm,
    _i22gloro.RideType? rideType,
    bool? isRecurring,
    bool? recurring,
    double? reliabilityScore,
    String? status,
    int? completedRides,
    int? cancelledRides,
    int? noShows,
    Object? matchedRequestId = _Undefined,
    Object? confirmedPartnerId = _Undefined,
    List<int>? excludedRequestIds = const _isc.$UndefinedList<int>(),
  }) {
    return RideRequest(
      id: id is int? ? id : this.id,
      ownerUserId: ownerUserId ?? this.ownerUserId,
      userName: userName ?? this.userName,
      role: role ?? this.role,
      pickupName: pickupName ?? this.pickupName,
      destinationName: destinationName ?? this.destinationName,
      dropName: dropName ?? this.dropName,
      pickupLat: pickupLat ?? this.pickupLat,
      pickupLng: pickupLng ?? this.pickupLng,
      pickupLatitude: pickupLatitude ?? this.pickupLatitude,
      pickupLongitude: pickupLongitude ?? this.pickupLongitude,
      destinationLat: destinationLat ?? this.destinationLat,
      destinationLng: destinationLng ?? this.destinationLng,
      dropLatitude: dropLatitude ?? this.dropLatitude,
      dropLongitude: dropLongitude ?? this.dropLongitude,
      departureTime: departureTime ?? this.departureTime,
      flexibilityMinutes: flexibilityMinutes ?? this.flexibilityMinutes,
      maxDetourKm: maxDetourKm ?? this.maxDetourKm,
      rideType: rideType ?? this.rideType,
      isRecurring: isRecurring ?? this.isRecurring,
      recurring: recurring ?? this.recurring,
      reliabilityScore: reliabilityScore ?? this.reliabilityScore,
      status: status ?? this.status,
      completedRides: completedRides ?? this.completedRides,
      cancelledRides: cancelledRides ?? this.cancelledRides,
      noShows: noShows ?? this.noShows,
      matchedRequestId: matchedRequestId is int?
          ? matchedRequestId
          : this.matchedRequestId,
      confirmedPartnerId: confirmedPartnerId is int?
          ? confirmedPartnerId
          : this.confirmedPartnerId,
      excludedRequestIds: excludedRequestIds is _isc.UndefinedSentinel
          ? this.excludedRequestIds?.map((e0) => e0).toList()
          : excludedRequestIds,
    );
  }
}
