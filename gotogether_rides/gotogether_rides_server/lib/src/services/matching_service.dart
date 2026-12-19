import '../generated/protocol.dart';

/// Contract re-export for the server package.
///
/// The canonical contract is defined in `shared_contract/lib/matching_service.dart`.
/// This file keeps the exact same signature inside the Serverpod server so the
/// endpoint and Member 2's implementation agree on one interface.
///
/// Signature (MUST NOT CHANGE without all three members agreeing):
/// `List<MatchResult> findMatches(RideRequest request, List<RideRequest> candidates, { int limit = 3 });`
abstract class MatchingService {
  List<MatchResult> findMatches(
    RideRequest request,
    List<RideRequest> candidates, {
    int limit = 3,
  });
}
