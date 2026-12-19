# linq_matching: Member 2 deliverable

Pure-Dart matching engine for LinQ SmartMatch. No Flutter or Serverpod dependency, so it
runs in tests, on the Serverpod server, or in a CLI.

## Files
| Path | Purpose |
|---|---|
| `lib/src/geo.dart` | Haversine, bearing, point-to-segment distance |
| `lib/src/scoring.dart` | Route, time, detour, reliability scoring |
| `lib/src/matching_service.dart` | `findMatches`, `findBackup`, `evaluateAll`, `evaluate` |
| `lib/src/config.dart` | All weights and thresholds (tune here) |
| `test/matching_test.dart` | 17 tests covering all required cases |
| `bin/demo.dart` | Scenario A (top matches) and B (cancellation recovery) |
| `docs/*.spy.yaml` | Suggested Serverpod models for Member 1 |
| `integration/ride_match_endpoint.dart.example` | Server endpoint glue |
| `OPENCODE_PROMPT.md` | Prompt that integrates, builds the UI and deploys |

## Run
```
dart pub get
dart test
dart run bin/demo.dart
```

## How it decides
- **Route (35%)**: pickup proximity 40%, destination proximity or "along the other's route" 40%, travel direction 20%.
- **Time (25%)**: departure windows (time +/- flexibility) must overlap; closer departures score higher. Recurring-both requests compare time of day only.
- **Detour (20%)**: extra km if either person takes the other (pickup -> drop-off -> own destination), straight-line x 1.3, checked against that person's max detour.
- **Reliability (20%)**: `(completed + 4) / (completed + cancelled + 2*noShows + 5)`.
- Hard rejects (never recommended, whatever the score): ride type differs, no time overlap, detour over limit, pickup/destination/direction incompatible, reliability < 40, candidate not `open`.

## Merging with teammates
1. Member 1 adds `docs/*.spy.yaml` fields (or tells you the differences), runs `serverpod generate`.
2. Copy `integration/ride_match_endpoint.dart.example` into the server endpoints folder; only `_toEngine` / `_toProtocol` change if names differ.
3. Member 3 calls `client.rideMatch.findMatches(id)`, `confirmRide`, `cancelPartner`. They never import the engine.

## Limits (say these to the jury)
Straight-line distance, not road routing; detour is an approximation; reliability uses seeded history; weights are untuned starting assumptions.
