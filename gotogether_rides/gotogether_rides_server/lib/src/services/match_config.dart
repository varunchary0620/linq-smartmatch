/// All matching weights and thresholds live here (no magic numbers elsewhere).
class MatchConfig {
  MatchConfig._();

  // Score weights (must sum to 1.0).
  static const double routeWeight = 0.35;
  static const double timeWeight = 0.25;
  static const double detourWeight = 0.20;
  static const double reliabilityWeight = 0.20;

  // Hard-reject thresholds.
  static const double minRouteScore = 35.0; // 0-100
  static const double minReliabilityScore = 40.0; // 0-100
  static const double maxPickupDistanceKm = 8.0; // km
  static const double maxDropDistanceKm = 8.0; // km

  // Route label cutoffs (based on route score).
  static const double highRouteLabelMin = 85.0;
  static const double goodRouteLabelMin = 65.0;

  // Default result cap.
  static const int defaultLimit = 3;

  // DB prefilter bounding-box delta (degrees). ~0.2 deg ~ 22km latitude.
  static const double boundingBoxDeltaDegrees = 0.20;
}
