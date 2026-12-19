# API Docs — LinQ SmartMatch (RideEndpoint)

All methods are on the generated client as client.ride.<method>(...).
Server validates inputs and throws RideException (message) for business/validation errors.

> Host note: Android emulator uses http://10.0.2.2:8080/. Physical device uses your machine LAN IP. localhost only works on desktop/iOS simulator.

## Models (key fields)
- **RideRequest**: id?, userName, ole (driver|passenger), pickupName/dropName, pickupLatitude/pickupLongitude/dropLatitude/dropLongitude (deg), departureTime (UTC), lexibilityMinutes (min), maxDetourKm (km), ideType (car|ike), ecurring (bool), eliabilityScore (0-100, **server-set**), status (vailable|confirmed|cancelled), createdAt (UTC).
- **MatchResult**: candidate (RideRequest), compatibilityScore/routeScore/timeScore/detourScore/reliabilityScore (0-100), estimatedDetourKm (km), outeLabel (High|Good|Moderate).
- **RideConfirmResult**: confirmation (RideConfirmation), passengerRequest, driverRequest.
- **RideCancelResult**: confirmation, cancelledRequest, eopenedRequest, ackupMatches (List<MatchResult>).

## Endpoints

### 1) createRideRequest(request) -> RideRequest
Creates a ride request. Server forces status=available, sets eliabilityScore (history/seeded/default 80.0) and createdAt. Client-supplied id/status/reliability are ignored.

Validation: non-empty names; role in {driver,passenger}; rideType in {car,bike}; lat [-90,90]; lng [-180,180]; departureTime not in past; flexibilityMinutes>=0; maxDetourKm>=0.

`dart
final req = RideRequest(
  userName: 'Rahul',
  role: 'passenger',
  pickupName: 'Ameerpet Metro',
  dropName: 'Gachibowli Wipro Circle',
  pickupLatitude: 17.4375,
  pickupLongitude: 78.4483,
  dropLatitude: 17.4401,
  dropLongitude: 78.3489,
  departureTime: DateTime.utc(2026, 6, 15, 3, 0, 0),
  flexibilityMinutes: 20,
  maxDetourKm: 6.0,
  rideType: 'car',
  recurring: true,
  reliabilityScore: 0, // ignored by server
  status: 'available', // ignored by server
  createdAt: DateTime.now().toUtc(), // ignored by server
);
final saved = await client.ride.createRideRequest(req);
`

### 2) getAvailableRideRequests({rideType, from, to, limit=50, offset=0}) -> List<RideRequest>
Returns only vailable requests, ordered by departureTime, paginated. Filters applied DB-side.

`dart
final available = await client.ride.getAvailableRideRequests(
  rideType: 'car',
  limit: 20,
  offset: 0,
);
`

### 3) indMatches(requestId) -> List<MatchResult>
Loads the request (must exist & be available), DB-pre-filters candidates (available, same rideType, not same user, time window overlap, pickup/drop bounding box), then runs the swappable MatchingService. Returns top 3, sorted desc. Hard-rejected candidates are omitted.

`dart
final matches = await client.ride.findMatches(saved.id!); // top 3
final top = matches.first;
print('  ');
`

### 4) confirmRide(requestId, candidateId) -> RideConfirmResult
Transactional + row-locked. Verifies both exist/available/not same user and that candidate is still a valid match. Creates a RideConfirmation and sets both requests to confirmed atomically. Prevents double-booking.

`dart
final confirm = await client.ride.confirmRide(myRequestId, top.candidate.id!);
print(confirm.confirmation.status); // confirmed
`

### 5) cancelRide(confirmedRideId, cancelledByRequestId) -> RideCancelResult
Transactional. Marks confirmation cancelled, sets cancelling request to cancelled and applies reliability penalty (−8, clamped 0-100), reopens the other request to vailable, then re-runs matching excluding the cancelled partner. Returns ranked backups.

`dart
final result = await client.ride.cancelRide(
  confirm.confirmation.id!,
  cancelledByRequestId,
);
// result.backupMatches excludes the cancelled partner
`

### 6) (dev only) seedDemoData() -> String
Idempotent demo seed (Hyderabad scenario). Refuses outside development mode.

`dart
await client.ride.seedDemoData();
`

## Errors
RideException { message } — show e.message in Flutter. Common cases: invalid fields, not found, not available, not a valid match, confirmation requires one passenger + one driver, double-booking attempt.
