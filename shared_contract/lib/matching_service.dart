import 'match_result.dart';
import 'ride_request.dart';

/// Shared matching engine contract. MUST NOT CHANGE without all three members
/// agreeing (Member 1 = backend, Member 2 = matching algorithm, Member 3 = UI).
///
/// - Pure function: no database, no Session, no network.
/// - The endpoint performs all DB pre-filtering (excludes same user,
///   non-available requests, and any cancelled partner) and passes plain lists.
/// - Returns matches sorted by `compatibilityScore` descending, capped at `limit`.
/// - Hard-rejected candidates are OMITTED from the output (not returned with a
///   low score).
/// - Units: distances in km, durations in minutes, DateTime in UTC.
abstract class MatchingService {
  List<MatchResult> findMatches(
    RideRequest request,
    List<RideRequest> candidates, {
    int limit = 3,
  });
}
