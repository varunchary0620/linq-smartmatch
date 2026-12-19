import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../util/ride_constants.dart';

/// Server-side reliability logic.
///
/// IMPORTANT: reliabilityScore must NEVER be accepted from the client.
/// The server sets it (seeded demo value or default) and applies penalties.
/// This keeps the rule in one small, documented place.
class ReliabilityService {
  ReliabilityService._();

  /// Resolve the reliability score for a new request.
  /// Uses the user's history (latest stored request) when present, otherwise a
  /// seeded demo value if known, otherwise [RideConstants.defaultReliabilityScore].
  static Future<double> resolveForNewRequest(
    Session session,
    String userName,
  ) async {
    // Fetch the most recent request for this user (if any).
    // Serverpod 4.x Order API doesn't expose a simple descending flag in the
    // generated helper here, so we pick the latest in memory (small per-user set).
    final history = await RideRequest.db.find(
      session,
      where: (t) => t.userName.equals(userName),
      orderBy: (t) => t.createdAt,
    );
    if (history.isNotEmpty) {
      final latest = history.last;
      return _clamp(latest.reliabilityScore);
    }

    final seeded = RideConstants.seededReliability[userName];
    if (seeded != null) {
      return _clamp(seeded);
    }

    return RideConstants.defaultReliabilityScore;
  }

  /// Apply a cancellation penalty and return the clamped new score.
  static double applyCancellationPenalty(double currentScore) {
    return _clamp(currentScore - RideConstants.cancelPenalty);
  }

  static double _clamp(double value) {
    if (value < RideConstants.minReliabilityScore) {
      return RideConstants.minReliabilityScore;
    }
    if (value > RideConstants.maxReliabilityScore) {
      return RideConstants.maxReliabilityScore;
    }
    return double.parse(value.toStringAsFixed(2));
  }
}
