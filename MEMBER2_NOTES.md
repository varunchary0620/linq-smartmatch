# Member 2 Notes — Matching Engine

You own the **real matching algorithm**. The backend (Member 1) and the contract are already wired so you can work independently and plug in with a one-line change.

## Contract (must not change without all 3 agreeing)
- Source of truth for fields: gotogether_rides_server/lib/src/models/*.spy.yaml.
- Plain-Dart mirror (no Serverpod dep): shared_contract/.
- Signature (exact):
`dart
abstract class MatchingService {
  List<MatchResult> findMatches(
    RideRequest request,
    List<RideRequest> candidates, { int limit = 3 });
}
`
Rules: pure function (NO db/session/network). Input is pre-filtered by the endpoint. Output sorted by compatibilityScore desc, capped at limit. Hard-rejected candidates are **omitted** (not low-scored). Units: km, minutes, UTC.

## What to implement
1. Create your real class implementing MatchingService (same method signature).
   - Server-side location (recommended): gotogether_rides_server/lib/src/services/real_matching_service.dart
   - It must implement the server interface: import 'matching_service.dart'; (which matches the contract).
2. Keep weights/thresholds in one config (see match_config.dart) or your own single config class — no magic numbers.

## The ONE-LINE swap (registry file)
File: gotogether_rides_server/lib/src/services/matching_service_registry.dart

Change:
`dart
static final MatchingService instance = const StubMatchingService();
`
to:
`dart
static final MatchingService instance = const RealMatchingService();
`
(and add the import). No endpoint code changes needed.

## How to test against shared_contract/ (before server integration)
`powershell
cd shared_contract
dart pub get
dart test
`
Write your unit tests against the plain-Dart types in shared_contract/lib/ using sample_data.dart (has Rahul + 5 compatible + 3 incompatible). This proves your logic without needing Postgres/Serverpod.

## Server-side verification after swap
`powershell
cd gotogether_rides/gotogether_rides_server
serverpod generate   # only if you changed models (you shouldn't)
dart test            # runs endpoint + demo scenario integration tests
`
The demo scenario test (	est/integration/demo_scenarios_test.dart) asserts: 5 compatible evaluated, top 3 returned, desc order, hard-rejects omitted, confirm/cancel works, cancelled partner excluded from backup.

## Notes
- The endpoint already DB-pre-filters (status available, same rideType, not same user, time window, bounding box) and excludes the cancelled partner on backup — your function stays pure.
- Keep field names/types identical to the contract (RideRequest/MatchResult).
