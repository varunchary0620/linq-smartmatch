/// All tunable numbers live here so weights/thresholds can be tested and adjusted
/// without touching the algorithm.
class MatchingConfig {
  // Score = 0.35 Route + 0.25 Time + 0.20 Detour + 0.20 Reliability (must sum to 1)
  final double weightRoute;
  final double weightTime;
  final double weightDetour;
  final double weightReliability;

  // Route thresholds (straight-line km, Haversine).
  final double fullScorePickupKm; // pickup score is 100 at or below this
  final double maxPickupKm; // pickups farther apart than this are rejected
  final double fullScoreDestinationKm;
  final double maxDestinationKm;
  final double
      maxDirectionDiffDeg; // trip bearings differing more than this are rejected
  final double
      corridorKm; // a destination within this distance of the other trip counts as partial overlap
  final double
      partialRouteMaxScore; // best destination score a partial overlap can earn

  // Time
  final double minTimeScore; // score at the very edge of the overlapping window

  // Detour (straight-line approximation scaled by a road factor)
  final double roadFactor;

  // Reliability
  final double minReliability;
  final int priorCompleted;
  final int priorBad;
  final int noShowWeight;

  const MatchingConfig({
    this.weightRoute = 0.35,
    this.weightTime = 0.25,
    this.weightDetour = 0.20,
    this.weightReliability = 0.20,
    this.fullScorePickupKm = 0.5,
    this.maxPickupKm = 6.0,
    this.fullScoreDestinationKm = 0.5,
    this.maxDestinationKm = 6.0,
    this.maxDirectionDiffDeg = 70.0,
    this.corridorKm = 2.0,
    this.partialRouteMaxScore = 85.0,
    this.minTimeScore = 30.0,
    this.roadFactor = 1.3,
    this.minReliability = 40.0,
    this.priorCompleted = 4,
    this.priorBad = 1,
    this.noShowWeight = 2,
  });
}
