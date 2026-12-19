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
import 'package:gotogether_rides_client/src/protocol/protocol.dart'
    as _i8owyg0j;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'ride_confirmation.dart' as _ijc4rpl7;
import 'ride_request.dart' as _i5hausiq;

/// Result returned after confirming a ride.
abstract class RideConfirmResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideConfirmResult._({
    required this.confirmation,
    required this.passengerRequest,
    required this.driverRequest,
  });

  factory RideConfirmResult({
    required _ijc4rpl7.RideConfirmation confirmation,
    required _i5hausiq.RideRequest passengerRequest,
    required _i5hausiq.RideRequest driverRequest,
  }) = _RideConfirmResultImpl;

  factory RideConfirmResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideConfirmResult(
      confirmation: _i8owyg0j.Protocol()
          .deserialize<_ijc4rpl7.RideConfirmation>(
            jsonSerialization['confirmation'],
          ),
      passengerRequest: _i8owyg0j.Protocol().deserialize<_i5hausiq.RideRequest>(
        jsonSerialization['passengerRequest'],
      ),
      driverRequest: _i8owyg0j.Protocol().deserialize<_i5hausiq.RideRequest>(
        jsonSerialization['driverRequest'],
      ),
    );
  }

  _ijc4rpl7.RideConfirmation confirmation;

  _i5hausiq.RideRequest passengerRequest;

  _i5hausiq.RideRequest driverRequest;

  /// Returns a shallow copy of this [RideConfirmResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideConfirmResult copyWith({
    _ijc4rpl7.RideConfirmation? confirmation,
    _i5hausiq.RideRequest? passengerRequest,
    _i5hausiq.RideRequest? driverRequest,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideConfirmResult',
      'confirmation': confirmation.toJson(),
      'passengerRequest': passengerRequest.toJson(),
      'driverRequest': driverRequest.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideConfirmResult',
      'confirmation': confirmation.toJsonForProtocol(),
      'passengerRequest': passengerRequest.toJsonForProtocol(),
      'driverRequest': driverRequest.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RideConfirmResultImpl extends RideConfirmResult {
  _RideConfirmResultImpl({
    required _ijc4rpl7.RideConfirmation confirmation,
    required _i5hausiq.RideRequest passengerRequest,
    required _i5hausiq.RideRequest driverRequest,
  }) : super._(
         confirmation: confirmation,
         passengerRequest: passengerRequest,
         driverRequest: driverRequest,
       );

  /// Returns a shallow copy of this [RideConfirmResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideConfirmResult copyWith({
    _ijc4rpl7.RideConfirmation? confirmation,
    _i5hausiq.RideRequest? passengerRequest,
    _i5hausiq.RideRequest? driverRequest,
  }) {
    return RideConfirmResult(
      confirmation: confirmation ?? this.confirmation.copyWith(),
      passengerRequest: passengerRequest ?? this.passengerRequest.copyWith(),
      driverRequest: driverRequest ?? this.driverRequest.copyWith(),
    );
  }
}
