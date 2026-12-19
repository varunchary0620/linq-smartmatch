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
import 'ride_request.dart' as _i5hausiq;

/// A scored match candidate for a ride request.
abstract class MatchResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MatchResult._({
    required this.candidate,
    required this.compatibilityScore,
    required this.routeScore,
    required this.timeScore,
    required this.detourScore,
    required this.reliabilityScore,
    required this.estimatedDetourKm,
    required this.routeLabel,
  });

  factory MatchResult({
    required _i5hausiq.RideRequest candidate,
    required double compatibilityScore,
    required double routeScore,
    required double timeScore,
    required double detourScore,
    required double reliabilityScore,
    required double estimatedDetourKm,
    required String routeLabel,
  }) = _MatchResultImpl;

  factory MatchResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return MatchResult(
      candidate: _i8owyg0j.Protocol().deserialize<_i5hausiq.RideRequest>(
        jsonSerialization['candidate'],
      ),
      compatibilityScore: (jsonSerialization['compatibilityScore'] as num)
          .toDouble(),
      routeScore: (jsonSerialization['routeScore'] as num).toDouble(),
      timeScore: (jsonSerialization['timeScore'] as num).toDouble(),
      detourScore: (jsonSerialization['detourScore'] as num).toDouble(),
      reliabilityScore: (jsonSerialization['reliabilityScore'] as num)
          .toDouble(),
      estimatedDetourKm: (jsonSerialization['estimatedDetourKm'] as num)
          .toDouble(),
      routeLabel: jsonSerialization['routeLabel'] as String,
    );
  }

  /// The candidate ride request.
  _i5hausiq.RideRequest candidate;

  /// Overall compatibility score (0-100), higher is better.
  double compatibilityScore;

  /// Route component score (0-100).
  double routeScore;

  /// Time component score (0-100).
  double timeScore;

  /// Detour component score (0-100).
  double detourScore;

  /// Reliability component score (0-100).
  double reliabilityScore;

  /// Estimated detour in kilometers.
  double estimatedDetourKm;

  /// "High" | "Good" | "Moderate" (derived from route score).
  String routeLabel;

  /// Returns a shallow copy of this [MatchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MatchResult copyWith({
    _i5hausiq.RideRequest? candidate,
    double? compatibilityScore,
    double? routeScore,
    double? timeScore,
    double? detourScore,
    double? reliabilityScore,
    double? estimatedDetourKm,
    String? routeLabel,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MatchResult',
      'candidate': candidate.toJson(),
      'compatibilityScore': compatibilityScore,
      'routeScore': routeScore,
      'timeScore': timeScore,
      'detourScore': detourScore,
      'reliabilityScore': reliabilityScore,
      'estimatedDetourKm': estimatedDetourKm,
      'routeLabel': routeLabel,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MatchResult',
      'candidate': candidate.toJsonForProtocol(),
      'compatibilityScore': compatibilityScore,
      'routeScore': routeScore,
      'timeScore': timeScore,
      'detourScore': detourScore,
      'reliabilityScore': reliabilityScore,
      'estimatedDetourKm': estimatedDetourKm,
      'routeLabel': routeLabel,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MatchResultImpl extends MatchResult {
  _MatchResultImpl({
    required _i5hausiq.RideRequest candidate,
    required double compatibilityScore,
    required double routeScore,
    required double timeScore,
    required double detourScore,
    required double reliabilityScore,
    required double estimatedDetourKm,
    required String routeLabel,
  }) : super._(
         candidate: candidate,
         compatibilityScore: compatibilityScore,
         routeScore: routeScore,
         timeScore: timeScore,
         detourScore: detourScore,
         reliabilityScore: reliabilityScore,
         estimatedDetourKm: estimatedDetourKm,
         routeLabel: routeLabel,
       );

  /// Returns a shallow copy of this [MatchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MatchResult copyWith({
    _i5hausiq.RideRequest? candidate,
    double? compatibilityScore,
    double? routeScore,
    double? timeScore,
    double? detourScore,
    double? reliabilityScore,
    double? estimatedDetourKm,
    String? routeLabel,
  }) {
    return MatchResult(
      candidate: candidate ?? this.candidate.copyWith(),
      compatibilityScore: compatibilityScore ?? this.compatibilityScore,
      routeScore: routeScore ?? this.routeScore,
      timeScore: timeScore ?? this.timeScore,
      detourScore: detourScore ?? this.detourScore,
      reliabilityScore: reliabilityScore ?? this.reliabilityScore,
      estimatedDetourKm: estimatedDetourKm ?? this.estimatedDetourKm,
      routeLabel: routeLabel ?? this.routeLabel,
    );
  }
}
