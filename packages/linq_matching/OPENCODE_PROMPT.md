# Paste this into OpenCode (run it from the root of the team's shared repo)

You are helping me, Member 2 of a 3-person hackathon team, finish and integrate the
matching engine for **LinQ SmartMatch** (ride matching for GoTogetherRides). Stack:
Flutter + Serverpod. Do not skip the verification steps. Never claim something works
unless you ran it and saw the output.

## Team rules (important)
- Member 1 owns the Serverpod project and the canonical `RideRequest` model.
- Member 3 owns the main Flutter screens.
- Work on branch `member2/matching-engine`. Make small commits.
- Do NOT edit files owned by others, except the explicit additions below. If a change to
  a shared file is unavoidable, make the smallest possible change and list it in your final report.
- Do not rename or change the fields of the canonical `RideRequest`. Adapt my mapping instead.

## Contract (must not change)
`MatchingService.findMatches(RideRequest, List<RideRequest>) -> List<MatchResult>`
sorted by score. Score = 0.35 Route + 0.25 Time + 0.20 Detour + 0.20 Reliability.

## Steps
1. **Place the package.** Copy the `linq_matching/` folder to `packages/linq_matching/`
   (create `packages/` if needed). Run `dart pub get` and `dart test` inside it.
   Fix any failing test or analyzer error you find, explaining each fix. Run
   `dart run bin/demo.dart` and show me the output.
2. **Wire into the server.** Add to the server `pubspec.yaml`:
   `linq_matching: { path: ../packages/linq_matching }` (adjust the path).
   - If a `RideRequest` model already exists in `server/lib/src/models/`, compare it with
     `packages/linq_matching/docs/ride_request.spy.yaml`. Missing fields go in as additive
     changes only (`matchedRequestId`, `excludedRequestIds`, reliability counters, `status`).
     Tell me exactly what you added.
   - If not, create the models from the three files in `docs/` (`ride_request`, `ride_type`, `match_result`).
   - Create `server/lib/src/endpoints/ride_match_endpoint.dart` from
     `integration/ride_match_endpoint.dart.example`, adapting to the real generated names.
   - Run `serverpod generate`, then create and apply the database migration
     (`serverpod create-migration`, then start the server with `--apply-migrations`).
3. **Seed demo data.** Add a `seedDemoData` endpoint method that inserts about 8 sample
   Hyderabad requests (the ones in `bin/demo.dart`). It must be safe to call twice.
4. **Server tests.** Add one integration test covering Scenario A (submit, find top 3) and
   Scenario B (confirm, cancel partner, backup excludes the cancelled partner).
5. **Match Lab UI (isolated).** In the Flutter app create only
   `lib/features/match_lab/` containing one screen, "Match Lab", reachable through a
   single added route or button. Material 3, no new state-management package (use what
   the app already uses, otherwise `setState`). It must:
   - let me pick pickup and destination from demo presets (Ameerpet, SR Nagar, Madhapur,
     Hitech City, Gachibowli, Begumpet, Secunderabad, Moosapet) or type lat/lng;
   - set departure time, flexibility (slider), max detour (slider), car/bike, recurring;
   - show the top 3 matches as cards: score gauge, bars for route/time/detour/reliability,
     detour km, departure, the engine's `explanation` text, and a Confirm button;
   - have a "Show rejected candidates and why" toggle (uses `evaluateAll`);
   - after confirming, a "Simulate cancellation" button that calls `cancelPartner` and shows
     the backup recommendation;
   - have loading, empty ("No compatible partner found") and error states.
   Use the generated Serverpod client; no mock data. Run `flutter analyze`.
6. **Run it for real.** Start Postgres/Redis as the Serverpod project requires, start the
   server locally, and run the two scenarios end-to-end. Show the actual output.
7. **Deploy.** Deploy the server the same way Member 1 set up (check the repo README and
   Serverpod docs for the current official method, e.g. Serverpod Cloud or Docker). Do not
   guess commands or invent credentials: if a login, token or project name is needed, stop
   and ask me. After deploying, point the Flutter client at the deployed URL via config
   (not hard-coded) and re-run both scenarios against it.
8. **Final report:** files added, shared files touched (with diffs), commands run, what
   passed, what is still untested, and the deployment URL.

## Honest-limits wording (use in UI help text and README)
Distances are straight-line (Haversine), not road distances. Detour is a geographic
approximation. Reliability uses seeded sample histories. Weights are initial design assumptions.
