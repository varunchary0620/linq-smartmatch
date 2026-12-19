# Message for Team (copy/paste)

Hi team — I pushed the **shared contract** so we can work in parallel without integration surprises.

**Repo folder:** `shared_contract/` (plain Dart package, no Serverpod dependency)

## What this is (the contract — DO NOT drift from it)
- **Source of truth:** Serverpod `.spy.yaml` models (I own these). `shared_contract/` is a plain-Dart mirror with the **same field names and types**.
- **Models:** `RideRequest` (id, userName, role, pickup/drop + lat/lng, departureTime UTC, flexibilityMinutes, maxDetourKm, rideType, recurring, reliabilityScore 0-100 server-set, status, createdAt UTC) and `MatchResult` (candidate, compatibilityScore/routeScore/timeScore/detourScore/reliabilityScore 0-100, estimatedDetourKm km, routeLabel High|Good|Moderate).
- **Matching signature (fixed):**
  ```dart
  abstract class MatchingService {
    List<MatchResult> findMatches(
      RideRequest request,
      List<RideRequest> candidates, { int limit = 3 });
  }
  ```
- **Rules:** pure function (no DB/session/network). Endpoint does DB pre-filtering and passes plain lists. Results sorted by `compatibilityScore` desc, capped at `limit`. Hard-rejected candidates are **omitted** (not low-scored). Units: **km, minutes, UTC**.

## How to use it
- **Member 2 (matching algorithm):** implement `MatchingService` in your own code against `shared_contract/` types. Test with `shared_contract/lib/sample_data.dart`. When integrating, you’ll drop your implementation into the server and I’ll swap it via a one-line registry change (I’ll point you to the file in `MEMBER2_NOTES.md`). Keep the signature/units exactly as above.
- **Member 3 (Flutter UI):** build screens against `shared_contract/lib/sample_data.dart` right now — it has ready-made `mockTop3ForRahul` and `mockBackupAfterKiranCancels` (realistic Hyderabad coords). When the server is ready, switch to the generated Serverpod client (`client.ride.*`) — the field names match.

**Please confirm you’ve pulled `shared_contract/` and agree to the field names + signature before coding further.** If anything needs to change, we decide together first (then I update the `.spy.yaml` + mirror). 

See `shared_contract/CONTRACT.md` for the full field table and integration checklist.
