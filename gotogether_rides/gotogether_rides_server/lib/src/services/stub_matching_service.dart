import 'dart:math';

import '../generated/protocol.dart';
import '../util/ride_constants.dart';
import 'match_config.dart';
import 'matching_service.dart';

/// Temporary stub matching engine (Member 1). Member 2 will replace this with
/// the real implementation; swap happens in matching_service_registry.dart.
///
/// Uses Haversine distance and the contract scoring formula:
/// Score = 0.35*Route + 0.25*Time + 0.20*Detour + 0.20*Reliability
/// Each component is 0-100. Hard-rejected candidates are omitted.
class StubMatchingService implements MatchingService {
  const StubMatchingService();

  @override
  List<MatchResult> findMatches(
    RideRequest request,
    List<RideRequest> candidates, {
    int limit = MatchConfig.defaultLimit,
  }) {
    final results = <MatchResult>[];

    for (final candidate in candidates) {
      final match = _evaluate(request, candidate);
      if (match != null) {
        results.add(match);
      }
    }

    results.sort(
      (a, b) => b.compatibilityScore.compareTo(a.compatibilityScore),
    );

    if (results.length <= limit) {
      return results;
    }
    return results.sublist(0, limit);
  }

  MatchResult? _evaluate(RideRequest request, RideRequest candidate) {
    // Hard reject: ride type must match.
    if (candidate.rideType != request.rideType) return null;

    // Hard reject: same user / same request should not be matched (defensive;
    // endpoint pre-filters too).
    if (candidate.id != null && candidate.id == request.id) return null;
    if (candidate.userName.trim().toLowerCase() ==
        request.userName.trim().toLowerCase()) {
      return null;
    }

    // A match must pair one passenger with one driver.
    if (candidate.role == request.role) return null;

    // Hard reject: candidate must be available.
    if (candidate.status != RideConstants.statusAvailable) return null;

    // Hard reject: time window (both sides' flexibility considered).
    final timeDiffMinutes = request.departureTime
        .difference(candidate.departureTime)
        .inMinutes
        .abs();
    final allowedWindow =
        request.flexibilityMinutes + candidate.flexibilityMinutes;
    if (timeDiffMinutes > allowedWindow) return null;

    // Hard reject: reliability below minimum.
    if (candidate.reliabilityScore < MatchConfig.minReliabilityScore) {
      return null;
    }

    // Distances (km) via Haversine.
    final pickupDistanceKm = _haversineKm(
      request.pickupLatitude,
      request.pickupLongitude,
      candidate.pickupLatitude,
      candidate.pickupLongitude,
    );
    final dropDistanceKm = _haversineKm(
      request.dropLatitude,
      request.dropLongitude,
      candidate.dropLatitude,
      candidate.dropLongitude,
    );

    // Hard reject: pickup/drop too far apart.
    if (pickupDistanceKm > MatchConfig.maxPickupDistanceKm) return null;
    if (dropDistanceKm > MatchConfig.maxDropDistanceKm) return null;

    // Estimated detour is the extra pickup+drop deviation (simple, explainable).
    final estimatedDetourKm = pickupDistanceKm + dropDistanceKm;

    // Hard reject: detour beyond either party's tolerance.
    final maxAllowedDetour = min(request.maxDetourKm, candidate.maxDetourKm);
    if (estimatedDetourKm > maxAllowedDetour) return null;

    // Component scores (0-100).
    final routeScore = _routeScore(pickupDistanceKm, dropDistanceKm);

    // Hard reject: route score too low (clearly wrong direction / poor fit).
    if (routeScore < MatchConfig.minRouteScore) return null;

    final timeScore = _timeScore(timeDiffMinutes, allowedWindow);
    final detourScore = _detourScore(estimatedDetourKm, maxAllowedDetour);
    final reliabilityComponent = _clampScore(candidate.reliabilityScore);

    final compatibilityScore =
        (MatchConfig.routeWeight * routeScore) +
        (MatchConfig.timeWeight * timeScore) +
        (MatchConfig.detourWeight * detourScore) +
        (MatchConfig.reliabilityWeight * reliabilityComponent);

    final routeLabel = _routeLabel(routeScore);

    return MatchResult(
      candidate: candidate,
      compatibilityScore: _round2(compatibilityScore),
      routeScore: _round2(routeScore),
      timeScore: _round2(timeScore),
      detourScore: _round2(detourScore),
      reliabilityScore: _round2(reliabilityComponent),
      estimatedDetourKm: _round2(estimatedDetourKm),
      routeLabel: routeLabel,
    );
  }

  double _routeScore(double pickupDistanceKm, double dropDistanceKm) {
    // 100 when coincident, degrades linearly with pickup+drop distance.
    // Normalized against the maximum acceptable pickup+drop distance.
    final maxTotal =
        MatchConfig.maxPickupDistanceKm + MatchConfig.maxDropDistanceKm;
    final total = pickupDistanceKm + dropDistanceKm;
    final score = 100.0 * (1.0 - (total / maxTotal));
    return _clampScore(score);
  }

  double _timeScore(int diffMinutes, int allowedWindow) {
    if (allowedWindow <= 0) {
      return diffMinutes == 0 ? 100.0 : 0.0;
    }
    final score = 100.0 * (1.0 - (diffMinutes / allowedWindow));
    return _clampScore(score);
  }

  double _detourScore(double estimatedDetourKm, double maxAllowedDetourKm) {
    if (maxAllowedDetourKm <= 0) {
      return estimatedDetourKm == 0 ? 100.0 : 0.0;
    }
    final score = 100.0 * (1.0 - (estimatedDetourKm / maxAllowedDetourKm));
    return _clampScore(score);
  }

  String _routeLabel(double routeScore) {
    if (routeScore >= MatchConfig.highRouteLabelMin) return 'High';
    if (routeScore >= MatchConfig.goodRouteLabelMin) return 'Good';
    return 'Moderate';
  }

  double _clampScore(double value) {
    if (value < 0) return 0;
    if (value > 100) return 100;
    return value;
  }

  double _round2(double value) => double.parse(value.toStringAsFixed(2));

  /// Haversine great-circle distance in kilometers.
  double _haversineKm(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadiusKm = 6371.0;
    final dLat = _toRadians(lat2 - lat1);
    final dLon = _toRadians(lon2 - lon1);
    final a =
        sin(dLat / 2) * sin(dLat / 2) +
        cos(_toRadians(lat1)) *
            cos(_toRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadiusKm * c;
  }

  double _toRadians(double degrees) => degrees * pi / 180.0;
}
