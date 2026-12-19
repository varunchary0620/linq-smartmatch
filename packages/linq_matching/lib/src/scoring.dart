import 'dart:math' as math;

import 'config.dart';
import 'geo.dart';
import 'models.dart';

double _clamp100(double v) => math.max(0.0, math.min(100.0, v));

/// 100 at/below [full], 0 at/above [zero], linear in between.
double linearScore(double value, {required double full, required double zero}) {
  if (value <= full) return 100.0;
  if (value >= zero) return 0.0;
  return 100.0 * (zero - value) / (zero - full);
}

// ---------------------------------------------------------------- ROUTE

class RouteAssessment {
  final double score;
  final double pickupKm;
  final double destinationKm;
  final double directionDiffDeg;
  final bool partialRoute;
  final String? rejection;
  const RouteAssessment(this.score, this.pickupKm, this.destinationKm,
      this.directionDiffDeg, this.partialRoute, this.rejection);
}

/// Route compatibility from pickup proximity, destination proximity (or a
/// partial-route corridor) and travel direction. Uses straight-line geometry only;
/// it does NOT claim real road-route overlap.
RouteAssessment assessRoute(RideRequest a, RideRequest b, MatchingConfig c) {
  final pickupKm =
      haversineKm(a.pickupLat, a.pickupLng, b.pickupLat, b.pickupLng);
  final destKm = haversineKm(
      a.destinationLat, a.destinationLng, b.destinationLat, b.destinationLng);

  final pickupScore =
      linearScore(pickupKm, full: c.fullScorePickupKm, zero: c.maxPickupKm);
  final proximity = linearScore(destKm,
      full: c.fullScoreDestinationKm, zero: c.maxDestinationKm);

  // Partial route: one person's destination lies near the other's trip line.
  final corridorA = distanceToSegmentKm(b.destinationLat, b.destinationLng,
      a.pickupLat, a.pickupLng, a.destinationLat, a.destinationLng);
  final corridorB = distanceToSegmentKm(a.destinationLat, a.destinationLng,
      b.pickupLat, b.pickupLng, b.destinationLat, b.destinationLng);
  final corridor = math.min(corridorA, corridorB);
  final corridorScore = corridor >= c.corridorKm
      ? 0.0
      : c.partialRouteMaxScore * (1 - corridor / c.corridorKm);
  final destScore = math.max(proximity, corridorScore);
  final partial = corridorScore > proximity;

  // Direction of travel.
  final lenA =
      haversineKm(a.pickupLat, a.pickupLng, a.destinationLat, a.destinationLng);
  final lenB =
      haversineKm(b.pickupLat, b.pickupLng, b.destinationLat, b.destinationLng);
  double diff = 0;
  if (lenA >= 0.5 && lenB >= 0.5) {
    diff = angleDiffDeg(
      bearingDeg(a.pickupLat, a.pickupLng, a.destinationLat, a.destinationLng),
      bearingDeg(b.pickupLat, b.pickupLng, b.destinationLat, b.destinationLng),
    );
  }
  final dirScore = _clamp100(100.0 * (1 - diff / 90.0));

  final score = 0.4 * pickupScore + 0.4 * destScore + 0.2 * dirScore;

  String? rejection;
  if (pickupKm > c.maxPickupKm) {
    rejection =
        'pickups ${pickupKm.toStringAsFixed(1)} km apart (max ${c.maxPickupKm.toStringAsFixed(1)} km)';
  } else if (destScore <= 0) {
    rejection =
        'destinations ${destKm.toStringAsFixed(1)} km apart and not along the same route';
  } else if (diff > c.maxDirectionDiffDeg) {
    rejection =
        'travel directions differ by ${diff.toStringAsFixed(0)} degrees';
  }
  return RouteAssessment(score, pickupKm, destKm, diff, partial, rejection);
}

// ----------------------------------------------------------------- TIME

class TimeAssessment {
  final double score;
  final double diffMinutes;
  final int overlapMinutes;
  final bool overlaps;
  final bool bothRecurring;
  const TimeAssessment(this.score, this.diffMinutes, this.overlapMinutes,
      this.overlaps, this.bothRecurring);
}

/// Departure-window overlap. If both are recurring commuters, only the
/// time of day is compared (dates are ignored).
TimeAssessment assessTime(RideRequest a, RideRequest b, MatchingConfig c) {
  final bothRecurring = a.isRecurring && b.isRecurring;
  final aDep = a.departureTime;
  DateTime bDep = b.departureTime;
  if (bothRecurring) {
    bDep = aDep.isUtc
        ? DateTime.utc(aDep.year, aDep.month, aDep.day, bDep.hour, bDep.minute)
        : DateTime(aDep.year, aDep.month, aDep.day, bDep.hour, bDep.minute);
  }
  final aStart = aDep.subtract(Duration(minutes: a.flexibilityMinutes));
  final aEnd = aDep.add(Duration(minutes: a.flexibilityMinutes));
  final bStart = bDep.subtract(Duration(minutes: b.flexibilityMinutes));
  final bEnd = bDep.add(Duration(minutes: b.flexibilityMinutes));

  final overlapStart = aStart.isAfter(bStart) ? aStart : bStart;
  final overlapEnd = aEnd.isBefore(bEnd) ? aEnd : bEnd;
  final overlaps = !overlapEnd.isBefore(overlapStart);
  final overlapMinutes =
      overlaps ? overlapEnd.difference(overlapStart).inMinutes : 0;

  final diff = aDep.difference(bDep).inSeconds.abs() / 60.0;
  final combined = (a.flexibilityMinutes + b.flexibilityMinutes).toDouble();
  final ratio = combined == 0 ? 0.0 : math.min(1.0, diff / combined);
  final score = overlaps ? 100.0 - (100.0 - c.minTimeScore) * ratio : 0.0;
  return TimeAssessment(score, diff, overlapMinutes, overlaps, bothRecurring);
}

// --------------------------------------------------------------- DETOUR

class DetourAssessment {
  final double detourKm;
  final int? bearerId;
  final String bearerName;
  final double score;
  final String? rejection;
  const DetourAssessment(this.detourKm, this.bearerId, this.bearerName,
      this.score, this.rejection);
}

double _carryDetourKm(
    RideRequest driver, RideRequest rider, double roadFactor) {
  final base = haversineKm(driver.pickupLat, driver.pickupLng,
      driver.destinationLat, driver.destinationLng);
  final via = haversineKm(driver.pickupLat, driver.pickupLng, rider.pickupLat,
          rider.pickupLng) +
      haversineKm(rider.pickupLat, rider.pickupLng, rider.destinationLat,
          rider.destinationLng) +
      haversineKm(rider.destinationLat, rider.destinationLng,
          driver.destinationLat, driver.destinationLng);
  return math.max(0.0, via - base) * roadFactor;
}

bool _fits(double detour, double max) =>
    max <= 0 ? detour <= 0.05 : detour <= max;

/// Estimated detour if either person takes the other along (pickup -> drop-off
/// -> own destination). Straight-line approximation x roadFactor, NOT road
/// routing. Eligible if at least one person's detour is within their own limit.
DetourAssessment assessDetour(RideRequest a, RideRequest b, MatchingConfig c) {
  final aCarriesB = _carryDetourKm(a, b, c.roadFactor);
  final bCarriesA = _carryDetourKm(b, a, c.roadFactor);
  final aOk = _fits(aCarriesB, a.maxDetourKm);
  final bOk = _fits(bCarriesA, b.maxDetourKm);

  final RideRequest bearer;
  final double detour;
  if (aOk && bOk) {
    final pickA = aCarriesB <= bCarriesA;
    bearer = pickA ? a : b;
    detour = pickA ? aCarriesB : bCarriesA;
  } else if (aOk) {
    bearer = a;
    detour = aCarriesB;
  } else if (bOk) {
    bearer = b;
    detour = bCarriesA;
  } else {
    final min = math.min(aCarriesB, bCarriesA);
    return DetourAssessment(
        min,
        null,
        '',
        0.0,
        'minimum detour ${min.toStringAsFixed(1)} km exceeds both riders\' limits '
            '(${a.maxDetourKm.toStringAsFixed(1)} / ${b.maxDetourKm.toStringAsFixed(1)} km)');
  }
  final limit = bearer.maxDetourKm;
  final score = limit <= 0 ? 100.0 : _clamp100(100.0 * (1 - detour / limit));
  return DetourAssessment(detour, bearer.id, bearer.userName, score, null);
}

// ---------------------------------------------------------- RELIABILITY

/// Smoothed completion rate: (completed + prior) / (completed + bad + prior),
/// where bad = cancellations + noShowWeight x no-shows. A new user starts at 80;
/// 50 completed + 1 cancel ~ 96; 10 completed + 10 cancelled ~ 56. It depends
/// on the ratio, not just the ride count.
double computeReliability(int completed, int cancelled, int noShows,
    {MatchingConfig config = const MatchingConfig()}) {
  final bad = cancelled + config.noShowWeight * noShows;
  final good = completed + config.priorCompleted;
  return _clamp100(100.0 * good / (good + bad + config.priorBad));
}
