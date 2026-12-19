
class MatchingResult {
  final String candidateId;
  final double matchScore;
  final double routeScore;
  final double timeScore;
  final double detourScore;
  final double reliabilityScore;
  final double estimatedDetourKm;
  final String explanation;

  MatchingResult({
    required this.candidateId,
    required this.matchScore,
    required this.routeScore,
    required this.timeScore,
    required this.detourScore,
    required this.reliabilityScore,
    required this.estimatedDetourKm,
    required this.explanation,
  });

  factory MatchingResult.fromJson(Map<String, dynamic> json) {
    return MatchingResult(
      candidateId: json['candidateId']?.toString() ?? '',
      matchScore: (json['matchScore'] as num).toDouble(),
      routeScore: (json['routeScore'] as num).toDouble(),
      timeScore: (json['timeScore'] as num).toDouble(),
      detourScore: (json['detourScore'] as num).toDouble(),
      reliabilityScore: (json['reliabilityScore'] as num).toDouble(),
      estimatedDetourKm:
          (json['estimatedDetourKm'] as num).toDouble(),
      explanation: json['explanation']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'candidateId': candidateId,
      'matchScore': matchScore,
      'routeScore': routeScore,
      'timeScore': timeScore,
      'detourScore': detourScore,
      'reliabilityScore': reliabilityScore,
      'estimatedDetourKm': estimatedDetourKm,
      'explanation': explanation,
    };
  }
}
