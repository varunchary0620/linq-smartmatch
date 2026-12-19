BEGIN;

--
-- ACTION ALTER TABLE
--
CREATE INDEX "ride_request_match_pool_idx" ON "ride_request" USING btree ("status", "pickupLat", "pickupLng");

--
-- MIGRATION VERSION FOR linq_smartmatch
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('linq_smartmatch', '20261219104938928-pickup-pool-index', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219104938928-pickup-pool-index', "timestamp" = now();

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
