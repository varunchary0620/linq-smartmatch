import 'ride_request.dart';

/// Plain Dart mirror of the Serverpod MatchResult protocol model.
///
/// SOURCE OF TRUTH: the Serverpod `.spy.yaml` model in
/// `gotogether_rides_server/lib/src/models/match_result.spy.yaml`.
///
/// Units: distances in km, durations in minutes, scores 0-100.
class MatchResult {
  /// The candidate ride request being evaluated.
  final RideRequest candidate;

  /// Overall compatibility score (0-100), higher is better.
  final double compatibilityScore;

  /// Component scores (each 0-100).
  final double routeScore;
  final double timeScore;
  final double detourScore;
  final double reliabilityScore;

  /// Estimated detour in km.
  final double estimatedDetourKm;

  /// "High" | "Good" | "Moderate" (derived from routeScore).
  final String routeLabel;

  const MatchResult({
    required this.candidate,
    required this.compatibilityScore,
    required this.routeScore,
    required this.timeScore,
    required this.detourScore,
    required this.reliabilityScore,
    required this.estimatedDetourKm,
    required this.routeLabel,
  });

  Map<String, Object?> toJson() => {
        'candidate': candidate.toJson(),
        'compatibilityScore': compatibilityScore,
        'routeScore': routeScore,
        'timeScore': timeScore,
        'detourScore': detourScore,
        'reliabilityScore': reliabilityScore,
        'estimatedDetourKm': estimatedDetourKm,
        'routeLabel': routeLabel,
      };

  factory MatchResult.fromJson(Map<String, Object?> json) {
    return MatchResult(
      candidate: RideRequest.fromJson(
        (json['candidate'] as Map).cast<String, Object?>(),
      ),
      compatibilityScore: (json['compatibilityScore'] as num).toDouble(),
      routeScore: (json['routeScore'] as num).toDouble(),
      timeScore: (json['timeScore'] as num).toDouble(),
      detourScore: (json['detourScore'] as num).toDouble(),
      reliabilityScore: (json['reliabilityScore'] as num).toDouble(),
      estimatedDetourKm: (json['estimatedDetourKm'] as num).toDouble(),
      routeLabel: json['routeLabel'] as String,
    );
  }
}
