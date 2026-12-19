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

/// Confirmation record for a matched passenger/driver pair.
/// Kept separate so cancelRide can take a confirmed ride ID cleanly.
abstract class RideConfirmation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideConfirmation._({
    this.id,
    required this.passengerRequestId,
    required this.driverRequestId,
    required this.status,
    required this.confirmedAt,
    this.cancelledAt,
    this.cancelledByRequestId,
  });

  factory RideConfirmation({
    int? id,
    required int passengerRequestId,
    required int driverRequestId,
    required String status,
    required DateTime confirmedAt,
    DateTime? cancelledAt,
    int? cancelledByRequestId,
  }) = _RideConfirmationImpl;

  factory RideConfirmation.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideConfirmation(
      id: jsonSerialization['id'] as int?,
      passengerRequestId: jsonSerialization['passengerRequestId'] as int,
      driverRequestId: jsonSerialization['driverRequestId'] as int,
      status: jsonSerialization['status'] as String,
      confirmedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['confirmedAt'],
      ),
      cancelledAt: jsonSerialization['cancelledAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['cancelledAt'],
            ),
      cancelledByRequestId: jsonSerialization['cancelledByRequestId'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// The passenger's ride request id.
  int passengerRequestId;

  /// The driver's ride request id.
  int driverRequestId;

  /// "confirmed" | "cancelled".
  String status;

  /// When the ride was confirmed (UTC).
  DateTime confirmedAt;

  /// When the ride was cancelled (UTC), if cancelled.
  DateTime? cancelledAt;

  /// The request id of the user who cancelled (passenger or driver request id).
  int? cancelledByRequestId;

  /// Returns a shallow copy of this [RideConfirmation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideConfirmation copyWith({
    int? id,
    int? passengerRequestId,
    int? driverRequestId,
    String? status,
    DateTime? confirmedAt,
    DateTime? cancelledAt = const _isc.$UndefinedDateTime(),
    int? cancelledByRequestId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideConfirmation',
      if (id != null) 'id': id,
      'passengerRequestId': passengerRequestId,
      'driverRequestId': driverRequestId,
      'status': status,
      'confirmedAt': confirmedAt.toJson(),
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
      if (cancelledByRequestId != null)
        'cancelledByRequestId': cancelledByRequestId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideConfirmation',
      if (id != null) 'id': id,
      'passengerRequestId': passengerRequestId,
      'driverRequestId': driverRequestId,
      'status': status,
      'confirmedAt': confirmedAt.toJson(),
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
      if (cancelledByRequestId != null)
        'cancelledByRequestId': cancelledByRequestId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideConfirmationImpl extends RideConfirmation {
  _RideConfirmationImpl({
    int? id,
    required int passengerRequestId,
    required int driverRequestId,
    required String status,
    required DateTime confirmedAt,
    DateTime? cancelledAt,
    int? cancelledByRequestId,
  }) : super._(
         id: id,
         passengerRequestId: passengerRequestId,
         driverRequestId: driverRequestId,
         status: status,
         confirmedAt: confirmedAt,
         cancelledAt: cancelledAt,
         cancelledByRequestId: cancelledByRequestId,
       );

  /// Returns a shallow copy of this [RideConfirmation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideConfirmation copyWith({
    Object? id = _Undefined,
    int? passengerRequestId,
    int? driverRequestId,
    String? status,
    DateTime? confirmedAt,
    DateTime? cancelledAt = const _isc.$UndefinedDateTime(),
    Object? cancelledByRequestId = _Undefined,
  }) {
    return RideConfirmation(
      id: id is int? ? id : this.id,
      passengerRequestId: passengerRequestId ?? this.passengerRequestId,
      driverRequestId: driverRequestId ?? this.driverRequestId,
      status: status ?? this.status,
      confirmedAt: confirmedAt ?? this.confirmedAt,
      cancelledAt: cancelledAt is _isc.UndefinedSentinel
          ? this.cancelledAt
          : cancelledAt,
      cancelledByRequestId: cancelledByRequestId is int?
          ? cancelledByRequestId
          : this.cancelledByRequestId,
    );
  }
}
