BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride_request" (
    "id" bigserial PRIMARY KEY,
    "ownerUserId" text NOT NULL,
    "userName" text NOT NULL,
    "pickupName" text NOT NULL,
    "destinationName" text NOT NULL,
    "pickupLat" double precision NOT NULL,
    "pickupLng" double precision NOT NULL,
    "destinationLat" double precision NOT NULL,
    "destinationLng" double precision NOT NULL,
    "departureTime" timestamp without time zone NOT NULL,
    "flexibilityMinutes" bigint NOT NULL,
    "maxDetourKm" double precision NOT NULL,
    "rideType" text NOT NULL,
    "isRecurring" boolean NOT NULL,
    "status" text NOT NULL,
    "completedRides" bigint NOT NULL,
    "cancelledRides" bigint NOT NULL,
    "noShows" bigint NOT NULL,
    "matchedRequestId" bigint,
    "excludedRequestIds" json
);

-- Indexes
CREATE INDEX "ride_request_status_idx" ON "ride_request" USING btree ("status");
CREATE INDEX "ride_request_owner_idx" ON "ride_request" USING btree ("ownerUserId");


--
-- MIGRATION VERSION FOR linq_smartmatch
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('linq_smartmatch', '20261219104046099-ride-matching', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219104046099-ride-matching', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
