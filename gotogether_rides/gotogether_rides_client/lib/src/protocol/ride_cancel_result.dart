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
import 'match_result.dart' as _iai9feud;
import 'ride_confirmation.dart' as _ijc4rpl7;
import 'ride_request.dart' as _i5hausiq;

/// Result returned after cancelling a confirmed ride, including backup options.
abstract class RideCancelResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideCancelResult._({
    required this.confirmation,
    required this.cancelledRequest,
    required this.reopenedRequest,
    required this.backupMatches,
  });

  factory RideCancelResult({
    required _ijc4rpl7.RideConfirmation confirmation,
    required _i5hausiq.RideRequest cancelledRequest,
    required _i5hausiq.RideRequest reopenedRequest,
    required List<_iai9feud.MatchResult> backupMatches,
  }) = _RideCancelResultImpl;

  factory RideCancelResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideCancelResult(
      confirmation: _i8owyg0j.Protocol()
          .deserialize<_ijc4rpl7.RideConfirmation>(
            jsonSerialization['confirmation'],
          ),
      cancelledRequest: _i8owyg0j.Protocol().deserialize<_i5hausiq.RideRequest>(
        jsonSerialization['cancelledRequest'],
      ),
      reopenedRequest: _i8owyg0j.Protocol().deserialize<_i5hausiq.RideRequest>(
        jsonSerialization['reopenedRequest'],
      ),
      backupMatches: _i8owyg0j.Protocol()
          .deserialize<List<_iai9feud.MatchResult>>(
            jsonSerialization['backupMatches'],
          ),
    );
  }

  _ijc4rpl7.RideConfirmation confirmation;

  _i5hausiq.RideRequest cancelledRequest;

  _i5hausiq.RideRequest reopenedRequest;

  /// Ranked backup matches for the reopened (non-cancelling) user.
  List<_iai9feud.MatchResult> backupMatches;

  /// Returns a shallow copy of this [RideCancelResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideCancelResult copyWith({
    _ijc4rpl7.RideConfirmation? confirmation,
    _i5hausiq.RideRequest? cancelledRequest,
    _i5hausiq.RideRequest? reopenedRequest,
    List<_iai9feud.MatchResult>? backupMatches,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideCancelResult',
      'confirmation': confirmation.toJson(),
      'cancelledRequest': cancelledRequest.toJson(),
      'reopenedRequest': reopenedRequest.toJson(),
      'backupMatches': backupMatches.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideCancelResult',
      'confirmation': confirmation.toJsonForProtocol(),
      'cancelledRequest': cancelledRequest.toJsonForProtocol(),
      'reopenedRequest': reopenedRequest.toJsonForProtocol(),
      'backupMatches': backupMatches.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RideCancelResultImpl extends RideCancelResult {
  _RideCancelResultImpl({
    required _ijc4rpl7.RideConfirmation confirmation,
    required _i5hausiq.RideRequest cancelledRequest,
    required _i5hausiq.RideRequest reopenedRequest,
    required List<_iai9feud.MatchResult> backupMatches,
  }) : super._(
         confirmation: confirmation,
         cancelledRequest: cancelledRequest,
         reopenedRequest: reopenedRequest,
         backupMatches: backupMatches,
       );

  /// Returns a shallow copy of this [RideCancelResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideCancelResult copyWith({
    _ijc4rpl7.RideConfirmation? confirmation,
    _i5hausiq.RideRequest? cancelledRequest,
    _i5hausiq.RideRequest? reopenedRequest,
    List<_iai9feud.MatchResult>? backupMatches,
  }) {
    return RideCancelResult(
      confirmation: confirmation ?? this.confirmation.copyWith(),
      cancelledRequest: cancelledRequest ?? this.cancelledRequest.copyWith(),
      reopenedRequest: reopenedRequest ?? this.reopenedRequest.copyWith(),
      backupMatches:
          backupMatches ??
          this.backupMatches.map((e0) => e0.copyWith()).toList(),
    );
  }
}
