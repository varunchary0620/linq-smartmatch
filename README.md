# LinQ SmartMatch

An authenticated ride-matching MVP built with Flutter, Dart, and Serverpod.
The Serverpod API owns ride requests and atomically confirms matches; the
independent `packages/linq_matching` Dart package scores route, time, detour,
and reliability compatibility.

## Project layout

- `linq_smartmatch_flutter/` — Material 3 Flutter app and email OTP sign-in.
- `linq_smartmatch_server/` — authenticated Serverpod endpoints, database
  models, migrations, and Docker deployment image.
- `linq_smartmatch_client/` — generated Serverpod protocol/client. Do not edit
  by hand; regenerate from the server package.
- `packages/linq_matching/` — pure-Dart matching engine with unit tests.

## Run locally

Prerequisites: Dart/Flutter and Serverpod CLI 4.2. The checked-in development
configuration uses Serverpod's embedded PostgreSQL; Docker is only needed if
you choose the optional Compose setup or want to build the deployment image.

```powershell
dart pub get
cd linq_smartmatch_server
serverpod runner start
```

In another terminal, attach with `serverpod start` from the project root or
use the Flutter app registered in `linq_smartmatch_server/pubspec.yaml`.
The local API is at `http://localhost:18080`. For a physical device, set
`SERVER_URL` to the development server's reachable HTTPS/HTTP URL using
`--dart-define=SERVER_URL=...`.

In development and tests, Serverpod uses its normal randomly generated OTPs,
expiry, and attempt limits, but writes login, registration, and password-reset
codes to the local server log instead of sending email. To test sign-in:

1. Keep the Serverpod runner running and request a code in the Flutter app.
2. In PowerShell, from `linq_smartmatch_server`, run
    `Get-Content .dart_tool\serverpod\runner.log -Wait | Select-String "DEV ONLY OTP"`.
3. Enter the newest code shown in that terminal. Codes expire after 15 minutes
and remain subject to Serverpod's normal attempt limits. Do not share them.

If the runner log is not present, use the terminal where `serverpod start` is
running; the same `DEV ONLY OTP` line is printed there. Use any test email
address you control locally—the address is only an identifier in development,
and no real email is sent.

This log delivery is enabled only in `development` and `test` run modes.
Staging and production use `ServerpodCloudEmailIdpConfig`, which requires the
Serverpod Cloud email/deployment configuration. Configure production secrets
through Serverpod Cloud or the deployment secret manager; never enable the
development callbacks, commit `config/passwords.yaml`, or use a fixed OTP.
Required local secret names are documented in
`linq_smartmatch_server/config/passwords.yaml.example`.
After sign-in, create a request and use **Add demo riders** to populate the
sample candidate pool. Demo seeding is disabled in production.

Pickup and destination fields search globally using Photon, an OpenStreetMap
geocoder. Type at least three characters and select a suggestion to use its
coordinates for matching. Search terms are sent to the public Photon service;
the UI displays OpenStreetMap attribution. Its public endpoint is best-effort
and intended for modest usage, not a production SLA. For higher traffic, proxy
and cache searches through the server or deploy a dedicated geocoder.

For a standalone local Flutter run, enable the demo-only controls explicitly:
`flutter run --dart-define=SMARTMATCH_DEMO=true`. The Serverpod runner's
development app already enables this flag. Normal and production builds omit
the cancellation simulation and demo-seeding controls.

## Verify

```powershell
cd packages/linq_matching
dart test
dart analyze
dart run bin/demo.dart

cd ../../linq_smartmatch_server
dart analyze
dart test

cd ../linq_smartmatch_flutter
flutter analyze
flutter build web --release
```

Serverpod model changes belong in `linq_smartmatch_server/lib/src/**/*.spy.yaml`.
Use the Serverpod migration workflow after model changes; generated protocol
code must not be edited manually.

## Deployment

The server includes a Dockerfile and production config template. Before
deploying, configure the real Serverpod pod URL, database, email provider, and
production secrets in the deployment environment. The Flutter client accepts
its API URL via `--dart-define=SERVER_URL=...`; do not hard-code deployment
addresses or commit credentials.

## Product limits

Matching runs on the server when requested; it is not continuous GPS tracking
or push-based live location. Route compatibility uses Haversine/straight-line
geometry, detour is an approximation, and reliability starts from seeded
sample histories. Scores and thresholds are initial design assumptions, not a
guarantee of safety, a booking, or a real road route.
