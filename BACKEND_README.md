# LinQ SmartMatch backend

This repository contains the existing Flutter application plus the Serverpod
backend in `linq_smartmatch_server/`. The older `rideMatch` endpoint remains
available for the current app. The canonical API is exposed as `client.ride`.

## Start locally

From `linq_smartmatch_server/`, set local-only database credentials and start
Postgres/Redis:

```powershell
$env:SERVERPOD_PASSWORD_database = "postgres"
$env:SERVERPOD_PASSWORD_redis = "redis"
docker compose up -d postgres redis
serverpod migrate
serverpod run
```

The API runs at `http://localhost:18080`. Redis is configured but disabled by
default in development; enable it in `config/development.yaml` if needed.

The latest migration recreates `ride_request` because the canonical contract
adds required columns. Apply it only after backing up a database that contains
important data.

## Client API

Generated client methods are in
`linq_smartmatch_client/lib/src/protocol/client.dart`:

```dart
Future<RideRequest> client.ride.createRideRequest(RideRequest request);
Future<List<RideRequest>> client.ride.getAvailableRideRequests({
  String? role,
  String? rideType,
});
Future<List<MatchResult>> client.ride.findMatches(int requestId);
Future<RideRequest> client.ride.confirmRide(int requestId, int candidateId);
Future<RideRequest> client.ride.cancelRide(int requestId);
Future<List<MatchResult>> client.ride.getBackupMatches(
  int requestId,
  int cancelledPartnerId,
);
```

`createRideRequest` ignores client-supplied `id`, `ownerUserId`, `status`, and
`reliabilityScore`. The server sets the owner from the authenticated session,
forces `available`, and calculates reliability from the demo history lookup,
defaulting to 80.

Ride statuses are `available`, `confirmed`, and `cancelled`. Matching uses
Member 2's `packages/linq_matching` engine and returns at most three eligible
results.

## Verification

Run:

```powershell
serverpod generate
dart analyze
dart test
```

For Flutter:

```powershell
cd ..\linq_smartmatch_flutter
flutter pub get
flutter analyze
flutter test
flutter build web --release
```

The server and client packages pass static analysis after generation. Integration
tests require Docker's Serverpod Postgres test service to be running.
