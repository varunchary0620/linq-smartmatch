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

abstract class MatchResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MatchResult._({
    required this.candidateId,
    required this.candidateName,
    required this.matchScore,
    required this.score,
    required this.routeScore,
    required this.timeScore,
    required this.detourScore,
    required this.reliabilityScore,
    required this.detourKm,
    required this.estimatedDetourKm,
    this.detourBearerId,
    required this.pickupDistanceKm,
    required this.destinationDistanceKm,
    required this.departureDiffMinutes,
    required this.partialRoute,
    required this.bothRecurring,
    required this.eligible,
    required this.rejectionReasons,
    required this.explanation,
  });

  factory MatchResult({
    required int candidateId,
    required String candidateName,
    required double matchScore,
    required double score,
    required double routeScore,
    required double timeScore,
    required double detourScore,
    required double reliabilityScore,
    required double detourKm,
    required double estimatedDetourKm,
    int? detourBearerId,
    required double pickupDistanceKm,
    required double destinationDistanceKm,
    required int departureDiffMinutes,
    required bool partialRoute,
    required bool bothRecurring,
    required bool eligible,
    required List<String> rejectionReasons,
    required String explanation,
  }) = _MatchResultImpl;

  factory MatchResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return MatchResult(
      candidateId: jsonSerialization['candidateId'] as int,
      candidateName: jsonSerialization['candidateName'] as String,
      matchScore: (jsonSerialization['matchScore'] as num).toDouble(),
      score: (jsonSerialization['score'] as num).toDouble(),
      routeScore: (jsonSerialization['routeScore'] as num).toDouble(),
      timeScore: (jsonSerialization['timeScore'] as num).toDouble(),
      detourScore: (jsonSerialization['detourScore'] as num).toDouble(),
      reliabilityScore: (jsonSerialization['reliabilityScore'] as num)
          .toDouble(),
      detourKm: (jsonSerialization['detourKm'] as num).toDouble(),
      estimatedDetourKm: (jsonSerialization['estimatedDetourKm'] as num)
          .toDouble(),
      detourBearerId: jsonSerialization['detourBearerId'] as int?,
      pickupDistanceKm: (jsonSerialization['pickupDistanceKm'] as num)
          .toDouble(),
      destinationDistanceKm: (jsonSerialization['destinationDistanceKm'] as num)
          .toDouble(),
      departureDiffMinutes: jsonSerialization['departureDiffMinutes'] as int,
      partialRoute: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['partialRoute'],
      ),
      bothRecurring: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['bothRecurring'],
      ),
      eligible: _isc.BoolJsonExtension.fromJson(jsonSerialization['eligible']),
      rejectionReasons: _ioc9kzm9.Protocol().deserialize<List<String>>(
        jsonSerialization['rejectionReasons'],
      ),
      explanation: jsonSerialization['explanation'] as String,
    );
  }

  int candidateId;

  String candidateName;

  /// Canonical contract alias for score.
  double matchScore;

  double score;

  double routeScore;

  double timeScore;

  double detourScore;

  double reliabilityScore;

  double detourKm;

  /// Canonical contract alias for detourKm.
  double estimatedDetourKm;

  int? detourBearerId;

  double pickupDistanceKm;

  double destinationDistanceKm;

  int departureDiffMinutes;

  bool partialRoute;

  bool bothRecurring;

  bool eligible;

  List<String> rejectionReasons;

  String explanation;

  /// Returns a shallow copy of this [MatchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MatchResult copyWith({
    int? candidateId,
    String? candidateName,
    double? matchScore,
    double? score,
    double? routeScore,
    double? timeScore,
    double? detourScore,
    double? reliabilityScore,
    double? detourKm,
    double? estimatedDetourKm,
    int? detourBearerId,
    double? pickupDistanceKm,
    double? destinationDistanceKm,
    int? departureDiffMinutes,
    bool? partialRoute,
    bool? bothRecurring,
    bool? eligible,
    List<String>? rejectionReasons,
    String? explanation,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MatchResult',
      'candidateId': candidateId,
      'candidateName': candidateName,
      'matchScore': matchScore,
      'score': score,
      'routeScore': routeScore,
      'timeScore': timeScore,
      'detourScore': detourScore,
      'reliabilityScore': reliabilityScore,
      'detourKm': detourKm,
      'estimatedDetourKm': estimatedDetourKm,
      if (detourBearerId != null) 'detourBearerId': detourBearerId,
      'pickupDistanceKm': pickupDistanceKm,
      'destinationDistanceKm': destinationDistanceKm,
      'departureDiffMinutes': departureDiffMinutes,
      'partialRoute': partialRoute,
      'bothRecurring': bothRecurring,
      'eligible': eligible,
      'rejectionReasons': rejectionReasons.toJson(),
      'explanation': explanation,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MatchResult',
      'candidateId': candidateId,
      'candidateName': candidateName,
      'matchScore': matchScore,
      'score': score,
      'routeScore': routeScore,
      'timeScore': timeScore,
      'detourScore': detourScore,
      'reliabilityScore': reliabilityScore,
      'detourKm': detourKm,
      'estimatedDetourKm': estimatedDetourKm,
      if (detourBearerId != null) 'detourBearerId': detourBearerId,
      'pickupDistanceKm': pickupDistanceKm,
      'destinationDistanceKm': destinationDistanceKm,
      'departureDiffMinutes': departureDiffMinutes,
      'partialRoute': partialRoute,
      'bothRecurring': bothRecurring,
      'eligible': eligible,
      'rejectionReasons': rejectionReasons.toJson(),
      'explanation': explanation,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MatchResultImpl extends MatchResult {
  _MatchResultImpl({
    required int candidateId,
    required String candidateName,
    required double matchScore,
    required double score,
    required double routeScore,
    required double timeScore,
    required double detourScore,
    required double reliabilityScore,
    required double detourKm,
    required double estimatedDetourKm,
    int? detourBearerId,
    required double pickupDistanceKm,
    required double destinationDistanceKm,
    required int departureDiffMinutes,
    required bool partialRoute,
    required bool bothRecurring,
    required bool eligible,
    required List<String> rejectionReasons,
    required String explanation,
  }) : super._(
         candidateId: candidateId,
         candidateName: candidateName,
         matchScore: matchScore,
         score: score,
         routeScore: routeScore,
         timeScore: timeScore,
         detourScore: detourScore,
         reliabilityScore: reliabilityScore,
         detourKm: detourKm,
         estimatedDetourKm: estimatedDetourKm,
         detourBearerId: detourBearerId,
         pickupDistanceKm: pickupDistanceKm,
         destinationDistanceKm: destinationDistanceKm,
         departureDiffMinutes: departureDiffMinutes,
         partialRoute: partialRoute,
         bothRecurring: bothRecurring,
         eligible: eligible,
         rejectionReasons: rejectionReasons,
         explanation: explanation,
       );

  /// Returns a shallow copy of this [MatchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MatchResult copyWith({
    int? candidateId,
    String? candidateName,
    double? matchScore,
    double? score,
    double? routeScore,
    double? timeScore,
    double? detourScore,
    double? reliabilityScore,
    double? detourKm,
    double? estimatedDetourKm,
    Object? detourBearerId = _Undefined,
    double? pickupDistanceKm,
    double? destinationDistanceKm,
    int? departureDiffMinutes,
    bool? partialRoute,
    bool? bothRecurring,
    bool? eligible,
    List<String>? rejectionReasons,
    String? explanation,
  }) {
    return MatchResult(
      candidateId: candidateId ?? this.candidateId,
      candidateName: candidateName ?? this.candidateName,
      matchScore: matchScore ?? this.matchScore,
      score: score ?? this.score,
      routeScore: routeScore ?? this.routeScore,
      timeScore: timeScore ?? this.timeScore,
      detourScore: detourScore ?? this.detourScore,
      reliabilityScore: reliabilityScore ?? this.reliabilityScore,
      detourKm: detourKm ?? this.detourKm,
      estimatedDetourKm: estimatedDetourKm ?? this.estimatedDetourKm,
      detourBearerId: detourBearerId is int?
          ? detourBearerId
          : this.detourBearerId,
      pickupDistanceKm: pickupDistanceKm ?? this.pickupDistanceKm,
      destinationDistanceKm:
          destinationDistanceKm ?? this.destinationDistanceKm,
      departureDiffMinutes: departureDiffMinutes ?? this.departureDiffMinutes,
      partialRoute: partialRoute ?? this.partialRoute,
      bothRecurring: bothRecurring ?? this.bothRecurring,
      eligible: eligible ?? this.eligible,
      rejectionReasons:
          rejectionReasons ?? this.rejectionReasons.map((e0) => e0).toList(),
      explanation: explanation ?? this.explanation,
    );
  }
}
