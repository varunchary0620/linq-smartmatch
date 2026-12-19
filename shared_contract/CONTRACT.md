# LinQ SmartMatch (GoTogetherRides) — Shared Contract

**Status:** Canonical. Do not break without all three members agreeing.  
**Owners:** Member 1 (Backend/DB) owns the canonical model + contract. Member 2 owns the matching implementation. Member 3 owns Flutter UI.

## Source of truth
- The Serverpod `.spy.yaml` model files in `gotogether_rides_server/lib/src/models/` are the **source of truth** for field names and types.
- This `shared_contract/` package is a **plain-Dart mirror** (no Serverpod dependency) so Member 2 and Member 3 can start immediately.
- On integration, the server uses the generated Serverpod classes. If there is any shape difference, add a `toContract` / `fromContract` mapper in **one file only** (server-side).

## Models

### RideRequest (table-backed in server)
| Field | Type | Notes / Units |
|---|---|---|
| `id` | `int?` | Serverpod row id (null before insert) |
| `userName` | `String` | Non-empty |
| `role` | `String` | `"driver"` \| `"passenger"` |
| `pickupName` | `String` | Non-empty |
| `dropName` | `String` | Non-empty |
| `pickupLatitude` | `double` | degrees, `[-90, 90]` |
| `pickupLongitude` | `double` | degrees, `[-180, 180]` |
| `dropLatitude` | `double` | degrees, `[-90, 90]` |
| `dropLongitude` | `double` | degrees, `[-180, 180]` |
| `departureTime` | `DateTime` | **UTC** |
| `flexibilityMinutes` | `int` | minutes, `>= 0` |
| `maxDetourKm` | `double` | kilometers, `>= 0` |
| `rideType` | `String` | `"car"` \| `"bike"` |
| `recurring` | `bool` | |
| `reliabilityScore` | `double` | `0-100`. **Server-set only** (never trusted from client) |
| `status` | `String` | `"available"` \| `"confirmed"` \| `"cancelled"` |
| `createdAt` | `DateTime` | **UTC**, server-set |

### MatchResult (protocol / non-table)
| Field | Type | Notes / Units |
|---|---|---|
| `candidate` | `RideRequest` | The evaluated candidate request |
| `compatibilityScore` | `double` | `0-100`, higher is better |
| `routeScore` | `double` | `0-100` |
| `timeScore` | `double` | `0-100` |
| `detourScore` | `double` | `0-100` |
| `reliabilityScore` | `double` | `0-100` (candidate's reliability component) |
| `estimatedDetourKm` | `double` | kilometers |
| `routeLabel` | `String` | `"High"` \| `"Good"` \| `"Moderate"` (derived from route score) |

## Matching engine contract

```dart
abstract class MatchingService {
  List<MatchResult> findMatches(
    RideRequest request,
    List<RideRequest> candidates, {
    int limit = 3,
  });
}
```

Rules (non-negotiable):
- **Pure function:** no database, no `Session`, no network, no side effects.
- **Endpoint owns pre-filtering:** the endpoint does DB-side filtering (exclude same user, non-available requests, and any cancelled partner) and passes plain lists in. This keeps the interface identical for backup matching after a cancellation.
- **Output:** sorted by `compatibilityScore` descending, capped at `limit` (default 3).
- **Hard rejects omitted:** candidates that fail hard thresholds are **not returned** (not returned with a low score).
- **Units:** distances in **km**, durations in **minutes**, `DateTime` in **UTC**.
- **Field names/types must match exactly** between this contract and the Serverpod models.

## Scoring (reference / stub)
`Score = 0.35*Route + 0.25*Time + 0.20*Detour + 0.20*Reliability` (each component 0-100).  
Route label: `High` / `Good` / `Moderate` from the route score.  
All weights and thresholds live in one config class (no magic numbers).

## How to use `shared_contract/`
- **Member 2 (matching):** implement `MatchingService` against `RideRequest`/`MatchResult` from this package. Write unit tests using `sample_data.dart`. When integrating, point the implementation at the generated Serverpod classes (same field names) or use the single-file mapper.
- **Member 3 (Flutter):** import `sample_data.dart` for ready-made mock `MatchResult` lists (`SampleData.mockTop3ForRahul`, `SampleData.mockBackupAfterKiranCancels`) to build screens before the server exists. When the real server is ready, switch to the generated Serverpod client (`client.ride.*`).

## Integration checklist (run together)
- [ ] Model field names/types identical (contract == `.spy.yaml` == generated Dart)
- [ ] `MatchingService.findMatches` signature identical
- [ ] Results sorted desc by `compatibilityScore`, capped at `limit`
- [ ] Same units everywhere: km, minutes, UTC
- [ ] Hard-rejected candidates omitted (not low-scored)
- [ ] `reliabilityScore` is server-set only
