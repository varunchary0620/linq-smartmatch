import 'config.dart';
import 'models.dart';
import 'scoring.dart';

double _r1(double v) => (v * 10).round() / 10.0;

/// Shared contract:
///   findMatches(RideRequest, List<RideRequest>) -> List<MatchResult> (sorted, eligible only)
class MatchingService {
  final MatchingConfig config;

  MatchingService({this.config = const MatchingConfig()}) {
    final sum = config.weightRoute +
        config.weightTime +
        config.weightDetour +
        config.weightReliability;
    if ((sum - 1.0).abs() > 1e-9) {
      throw ArgumentError('Matching weights must sum to 1.0 (got $sum)');
    }
  }

  /// Top [limit] eligible partners, best first. Ineligible candidates are
  /// rejected outright, never recommended however high their score.
  List<MatchResult> findMatches(
    RideRequest request,
    List<RideRequest> candidates, {
    int limit = 3,
    Set<int> excludeIds = const {},
  }) {
    return evaluateAll(request, candidates, excludeIds: excludeIds)
        .where((r) => r.eligible)
        .take(limit)
        .toList();
  }

  /// Cancellation recovery: same engine, cancelled partner(s) excluded.
  List<MatchResult> findBackup(
    RideRequest request,
    List<RideRequest> candidates, {
    required Set<int> cancelledPartnerIds,
    int limit = 1,
  }) =>
      findMatches(request, candidates,
          limit: limit, excludeIds: cancelledPartnerIds);

  /// Every candidate evaluated (eligible first, then rejected) - for the
  /// "why was X rejected?" demo view and debugging.
  List<MatchResult> evaluateAll(
    RideRequest request,
    List<RideRequest> candidates, {
    Set<int> excludeIds = const {},
  }) {
    final results = <MatchResult>[];
    for (final c in candidates) {
      if (c.id == request.id || excludeIds.contains(c.id)) continue;
      results.add(evaluate(request, c));
    }
    results.sort(_compare);
    return results;
  }

  MatchResult evaluate(RideRequest request, RideRequest candidate) {
    final reasons = <String>[];

    if (candidate.status != 'open' && candidate.status != 'available') {
      reasons.add('candidate is not open (status: ${candidate.status})');
    }
    if (request.rideType != candidate.rideType) {
      reasons.add(
          'ride types differ (${request.rideType.name} vs ${candidate.rideType.name})');
    }

    final route = assessRoute(request, candidate, config);
    final time = assessTime(request, candidate, config);
    final detour = assessDetour(request, candidate, config);
    final rel = computeReliability(
        candidate.completedRides, candidate.cancelledRides, candidate.noShows,
        config: config);

    if (route.rejection != null) reasons.add(route.rejection!);
    if (!time.overlaps) {
      reasons.add(
          'departure windows do not overlap (${time.diffMinutes.round()} min apart)');
    }
    if (detour.rejection != null) reasons.add(detour.rejection!);
    if (rel < config.minReliability) {
      reasons.add(
          'reliability ${rel.round()}/100 is below ${config.minReliability.round()}');
    }

    final score = config.weightRoute * route.score +
        config.weightTime * time.score +
        config.weightDetour * detour.score +
        config.weightReliability * rel;

    final eligible = reasons.isEmpty;
    final explanation = eligible
        ? 'Pickups ${route.pickupKm.toStringAsFixed(1)} km apart, destinations '
            '${route.destinationKm.toStringAsFixed(1)} km apart'
            '${route.partialRoute ? ' (partial route overlap)' : ''}; '
            'departures ${time.diffMinutes.round()} min apart; estimated detour '
            '${detour.detourKm.toStringAsFixed(1)} km (${detour.bearerName} adjusts); '
            'reliability ${rel.round()}/100'
            '${time.bothRecurring ? '; both recurring commuters' : ''}.'
        : 'Rejected: ${reasons.join('; ')}.';

    return MatchResult(
      candidateId: candidate.id,
      candidateName: candidate.userName,
      score: _r1(score),
      routeScore: _r1(route.score),
      timeScore: _r1(time.score),
      detourScore: _r1(detour.score),
      reliabilityScore: _r1(rel),
      detourKm: _r1(detour.detourKm),
      detourBearerId: detour.bearerId,
      pickupDistanceKm: _r1(route.pickupKm),
      destinationDistanceKm: _r1(route.destinationKm),
      departureDiffMinutes: time.diffMinutes.round(),
      partialRoute: route.partialRoute,
      bothRecurring: time.bothRecurring,
      eligible: eligible,
      rejectionReasons: reasons,
      explanation: explanation,
    );
  }

  static int _compare(MatchResult a, MatchResult b) {
    if (a.eligible != b.eligible) return a.eligible ? -1 : 1;
    final s = b.score.compareTo(a.score);
    if (s != 0) return s;
    final d = a.detourKm.compareTo(b.detourKm);
    if (d != 0) return d;
    return a.candidateId.compareTo(b.candidateId);
  }
}
