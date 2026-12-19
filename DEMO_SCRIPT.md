# LinQ SmartMatch — Demo Script (Jury)

Deterministic, end-to-end demo using the seeded Hyderabad data.

## Prereqs
- Server running (dart run bin/main.dart --apply-migrations in gotogether_rides_server/).
- DB/Redis up (docker compose up --build --detach).

## Data (Hyderabad, UTC times = IST-5:30)
- Passenger: **Rahul** (Ameerpet Metro -> Gachibowli Wipro Circle, departs 2026-06-15 03:00:00Z = 08:30 IST, car, flexibility 20 min, maxDetour 6 km)
- 5 compatible drivers:
  - **Kiran** (SR Nagar -> Gachibowli DLF, 03:15:00Z / 08:45 IST, reliability 92)
  - **Arjun** (Kukatpally KPHB -> Financial District, 03:00:00Z / 08:30 IST, reliability 84)
  - **Meera** (Ameerpet Big Bazaar -> Nanakramguda, 03:10:00Z / 08:40 IST, reliability 95)
  - **Sana** (Begumpet -> Gachibowli Infosys, 02:50:00Z / 08:20 IST, reliability 79)
  - **Vikram** (Panjagutta -> Raidurg, 03:20:00Z / 08:50 IST, reliability 73)
- 3 incompatible (hard-rejected): **INCOMPATIBLE_WrongDirection** (Secunderabad->Uppal), **INCOMPATIBLE_WrongTime** (15:30 IST), **INCOMPATIBLE_BikeVsCar** (bike).

## Scenario A — successful matching (ranked top 3 of 5)
1. **Seed (idempotent, dev only)**
   - Call: client.ride.seedDemoData()
   - Expected: "ok" (9 demo requests inserted/refreshed).

2. **List available requests**
   - Call: client.ride.getAvailableRideRequests(rideType: 'car')
   - Expected: includes Rahul + the 5 compatible drivers (and the 2 car incompatibles) with status = available, ordered by departureTime.

3. **Find matches for Rahul**
   - Get Rahul's id from step 2, then call: client.ride.findMatches(rahulId)
   - Expected (top 3, sorted by compatibilityScore desc):
     - 3 results only (of 5 compatible evaluated); **no** INCOMPATIBLE_* user.
     - Each result has candidate, compatibilityScore, outeScore, 	imeScore, detourScore, eliabilityScore, estimatedDetourKm (km), outeLabel (High/Good/Moderate).
     - Typical order with stub engine: Kiran/Meera near top (close route + good reliability), Arjun/Sana/Vikram following; exact numbers depend on engine but ordering is descending and deterministic.

## Scenario B — cancellation + backup recommendation
4. **Confirm the top match**
   - Call: client.ride.confirmRide(rahulId, topCandidateId)
   - Expected: RideConfirmResult with confirmation.status == confirmed; both Rahul and the top candidate now status == confirmed.

5. **Partner cancels**
   - Call: client.ride.cancelRide(confirmation.id, topCandidateId) (cancelled by the partner)
   - Expected:
     - confirmation.status == cancelled.
     - cancelledRequest = the partner, status == cancelled, eliabilityScore reduced by 8 (clamped 0-100).
     - eopenedRequest = Rahul, status == available.
     - ackupMatches = ranked list (up to 3) of remaining compatible drivers, **excluding the cancelled partner**, sorted desc by compatibilityScore.

6. **(Optional) Verify exclusion**
   - Call: client.ride.findMatches(rahulId) again.
   - Expected: the cancelled partner never appears; remaining compatible drivers are returned.

## What to show the jury
- The match list (top 3) with component scores + route labels.
- The confirmation record (ids + confirmed status).
- The cancel result showing the reliability penalty and the backup list that excludes the cancelled partner.
