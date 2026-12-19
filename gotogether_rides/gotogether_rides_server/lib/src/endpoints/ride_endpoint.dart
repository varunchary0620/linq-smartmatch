import 'package:serverpod/serverpod.dart';

import '../dev/demo_seed.dart';
import '../generated/protocol.dart';
import '../services/match_config.dart';
import '../services/matching_service_registry.dart';
import '../services/reliability_service.dart';
import '../util/ride_constants.dart';

/// Ride matching API for LinQ SmartMatch (GoTogetherRides).
///
/// All methods validate input, never trust client-supplied reliability/status,
/// and use structured logging. Matching uses the swappable MatchingService.
class RideEndpoint extends Endpoint {
  /// Submit a new ride request. Server sets reliabilityScore, status, createdAt.
  Future<RideRequest> createRideRequest(
    Session session,
    RideRequest request,
  ) async {
    _validateRideRequest(request);

    final reliability = await ReliabilityService.resolveForNewRequest(
      session,
      request.userName.trim(),
    );
    final now = DateTime.now().toUtc();

    // Ignore client-supplied id/status/reliability/createdAt.
    final toInsert = RideRequest(
      userName: request.userName.trim(),
      role: request.role.trim().toLowerCase(),
      pickupName: request.pickupName.trim(),
      dropName: request.dropName.trim(),
      pickupLatitude: request.pickupLatitude,
      pickupLongitude: request.pickupLongitude,
      dropLatitude: request.dropLatitude,
      dropLongitude: request.dropLongitude,
      departureTime: request.departureTime.toUtc(),
      flexibilityMinutes: request.flexibilityMinutes,
      maxDetourKm: request.maxDetourKm,
      rideType: request.rideType.trim().toLowerCase(),
      recurring: request.recurring,
      reliabilityScore: reliability,
      status: RideConstants.statusAvailable,
      createdAt: now,
    );

    final saved = await RideRequest.db.insertRow(session, toInsert);

    session.log(
      'createRideRequest: saved request id=${saved.id} user=${saved.userName} '
      'role=${saved.role} rideType=${saved.rideType} status=${saved.status} '
      'reliability=${saved.reliabilityScore}',
    );

    return saved;
  }

  /// List available ride requests, with optional filters and pagination.
  Future<List<RideRequest>> getAvailableRideRequests(
    Session session, {
    String? rideType,
    DateTime? from,
    DateTime? to,
    int limit = 50,
    int offset = 0,
  }) async {
    if (limit <= 0 || limit > 200) {
      throw RideException(message: 'limit must be between 1 and 200.');
    }
    if (offset < 0) {
      throw RideException(message: 'offset must be >= 0.');
    }
    String? normalizedRideType;
    if (rideType != null) {
      normalizedRideType = rideType.trim().toLowerCase();
      if (!RideConstants.allowedRideTypes.contains(normalizedRideType)) {
        throw RideException(
          message:
              'rideType must be one of: ${RideConstants.allowedRideTypes.join(', ')}.',
        );
      }
    }
    if (from != null && to != null && from.isAfter(to)) {
      throw RideException(message: 'from must be before or equal to to.');
    }

    final results = await RideRequest.db.find(
      session,
      where: (t) {
        var expr = t.status.equals(RideConstants.statusAvailable);
        if (normalizedRideType != null) {
          expr = expr & t.rideType.equals(normalizedRideType);
        }
        if (from != null) {
          expr = expr & (t.departureTime >= from.toUtc());
        }
        if (to != null) {
          expr = expr & (t.departureTime <= to.toUtc());
        }
        return expr;
      },
      orderBy: (t) => t.departureTime,
      limit: limit,
      offset: offset,
    );

    session.log(
      'getAvailableRideRequests: returned ${results.length} rows '
      '(rideType=$normalizedRideType from=$from to=$to limit=$limit offset=$offset)',
    );

    return results;
  }

  /// Find top matches for a request. DB pre-filters candidates, then the
  /// swappable MatchingService ranks and caps the result.
  Future<List<MatchResult>> findMatches(
    Session session,
    int requestId,
  ) async {
    final request = await RideRequest.db.findById(session, requestId);
    if (request == null) {
      throw RideException(message: 'Ride request $requestId was not found.');
    }
    if (request.status != RideConstants.statusAvailable) {
      throw RideException(
        message:
            'Ride request $requestId is not available (status=${request.status}).',
      );
    }

    final candidates = await _fetchCandidates(
      session,
      request,
      excludeUserName: null,
    );

    final matches = MatchingServiceRegistry.instance.findMatches(
      request,
      candidates,
      limit: MatchConfig.defaultLimit,
    );

    session.log(
      'findMatches: requestId=$requestId candidates=${candidates.length} '
      'matches=${matches.length}',
    );

    return matches;
  }

  /// Confirm a ride between a passenger request and a driver request.
  /// Transactional + row-locked to prevent double booking.
  Future<RideConfirmResult> confirmRide(
    Session session,
    int requestId,
    int candidateId,
  ) async {
    if (requestId == candidateId) {
      throw RideException(
        message: 'requestId and candidateId must be different.',
      );
    }

    final result = await session.db.transaction<RideConfirmResult>((
      transaction,
    ) async {
      // Lock rows in a stable order to avoid deadlocks.
      final ids = [requestId, candidateId]..sort();
      await RideRequest.db.lockRows(
        session,
        where: (t) => t.id.inSet(ids.toSet()),
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );

      final request = await RideRequest.db.findById(
        session,
        requestId,
        transaction: transaction,
      );
      final candidate = await RideRequest.db.findById(
        session,
        candidateId,
        transaction: transaction,
      );

      if (request == null) {
        throw RideException(message: 'Ride request $requestId was not found.');
      }
      if (candidate == null) {
        throw RideException(
          message: 'Candidate request $candidateId was not found.',
        );
      }
      if (request.status != RideConstants.statusAvailable) {
        throw RideException(message: 'Request $requestId is not available.');
      }
      if (candidate.status != RideConstants.statusAvailable) {
        throw RideException(
          message: 'Candidate $candidateId is not available.',
        );
      }
      if (request.userName.trim().toLowerCase() ==
          candidate.userName.trim().toLowerCase()) {
        throw RideException(
          message: 'Cannot confirm a ride with the same user.',
        );
      }

      // Determine passenger/driver pair for the confirmation record.
      final RideRequest passenger;
      final RideRequest driver;
      if (request.role == RideConstants.rolePassenger &&
          candidate.role == RideConstants.roleDriver) {
        passenger = request;
        driver = candidate;
      } else if (request.role == RideConstants.roleDriver &&
          candidate.role == RideConstants.rolePassenger) {
        passenger = candidate;
        driver = request;
      } else {
        // Allow either side to initiate, but require one passenger + one driver.
        throw RideException(
          message:
              'Confirmation requires one passenger and one driver request.',
        );
      }

      // Ensure candidate is still a valid match per engine rules.
      final matches = MatchingServiceRegistry.instance.findMatches(
        request,
        [candidate],
        limit: 1,
      );
      if (matches.isEmpty) {
        throw RideException(
          message: 'Candidate $candidateId is no longer a valid match.',
        );
      }

      final now = DateTime.now().toUtc();
      final confirmation = await RideConfirmation.db.insertRow(
        session,
        RideConfirmation(
          passengerRequestId: passenger.id!,
          driverRequestId: driver.id!,
          status: RideConstants.statusConfirmed,
          confirmedAt: now,
          cancelledAt: null,
          cancelledByRequestId: null,
        ),
        transaction: transaction,
      );

      final updatedRequest = await RideRequest.db.updateRow(
        session,
        request.copyWith(status: RideConstants.statusConfirmed),
        transaction: transaction,
      );
      final updatedCandidate = await RideRequest.db.updateRow(
        session,
        candidate.copyWith(status: RideConstants.statusConfirmed),
        transaction: transaction,
      );

      final updatedPassenger = updatedRequest.id == passenger.id
          ? updatedRequest
          : updatedCandidate;
      final updatedDriver = updatedRequest.id == driver.id
          ? updatedRequest
          : updatedCandidate;

      session.log(
        'confirmRide: confirmationId=${confirmation.id} requestId=$requestId '
        'candidateId=$candidateId passenger=${updatedPassenger.id} driver=${updatedDriver.id}',
      );

      return RideConfirmResult(
        confirmation: confirmation,
        passengerRequest: updatedPassenger,
        driverRequest: updatedDriver,
      );
    });

    return result;
  }

  /// DEV ONLY: seed demo data (idempotent). Disabled outside development.
  Future<String> seedDemoData(Session session) async {
    if (session.serverpod.runMode != 'development') {
      throw RideException(
        message: 'seedDemoData is only available in development mode.',
      );
    }
    await DemoSeed.seed(session);
    session.log('seedDemoData: demo data seeded.');
    return 'ok';
  }

  /// Cancel a confirmed ride. Applies reliability penalty to the cancelling
  /// user, reopens the other side, and returns ranked backup recommendations
  /// that exclude the cancelled partner.
  Future<RideCancelResult> cancelRide(
    Session session,
    int confirmedRideId,
    int cancelledByRequestId,
  ) async {
    final result = await session.db.transaction<RideCancelResult>((
      transaction,
    ) async {
      final confirmation = await RideConfirmation.db.findById(
        session,
        confirmedRideId,
        transaction: transaction,
      );
      if (confirmation == null) {
        throw RideException(
          message: 'Confirmation $confirmedRideId was not found.',
        );
      }
      if (confirmation.status != RideConstants.statusConfirmed) {
        throw RideException(
          message:
              'Confirmation $confirmedRideId is not active (status=${confirmation.status}).',
        );
      }

      final passengerId = confirmation.passengerRequestId;
      final driverId = confirmation.driverRequestId;
      if (cancelledByRequestId != passengerId &&
          cancelledByRequestId != driverId) {
        throw RideException(
          message:
              'cancelledByRequestId must be one of the confirmed ride participants.',
        );
      }

      // Lock both request rows.
      final ids = [passengerId, driverId]..sort();
      await RideRequest.db.lockRows(
        session,
        where: (t) => t.id.inSet(ids.toSet()),
        lockMode: LockMode.forUpdate,
        transaction: transaction,
      );

      final passenger = await RideRequest.db.findById(
        session,
        passengerId,
        transaction: transaction,
      );
      final driver = await RideRequest.db.findById(
        session,
        driverId,
        transaction: transaction,
      );
      if (passenger == null || driver == null) {
        throw RideException(
          message: 'Confirmed ride participants could not be loaded.',
        );
      }

      final cancellingRequest = cancelledByRequestId == passengerId
          ? passenger
          : driver;
      final otherRequest = cancelledByRequestId == passengerId
          ? driver
          : passenger;

      final now = DateTime.now().toUtc();
      final updatedConfirmation = await RideConfirmation.db.updateRow(
        session,
        confirmation.copyWith(
          status: RideConstants.statusCancelled,
          cancelledAt: now,
          cancelledByRequestId: cancelledByRequestId,
        ),
        transaction: transaction,
      );

      // Cancelling user's request becomes cancelled + reliability penalty.
      final penalisedScore = ReliabilityService.applyCancellationPenalty(
        cancellingRequest.reliabilityScore,
      );
      final updatedCancelling = await RideRequest.db.updateRow(
        session,
        cancellingRequest.copyWith(
          status: RideConstants.statusCancelled,
          reliabilityScore: penalisedScore,
        ),
        transaction: transaction,
      );

      // Other user's request is reopened for matching.
      final updatedOther = await RideRequest.db.updateRow(
        session,
        otherRequest.copyWith(status: RideConstants.statusAvailable),
        transaction: transaction,
      );

      // Re-run matching for the reopened request, excluding the cancelled partner.
      final candidates = await _fetchCandidates(
        session,
        updatedOther,
        excludeUserName: updatedCancelling.userName,
        transaction: transaction,
      );
      final backups = MatchingServiceRegistry.instance.findMatches(
        updatedOther,
        candidates,
        limit: MatchConfig.defaultLimit,
      );

      session.log(
        'cancelRide: confirmationId=$confirmedRideId cancelledBy=$cancelledByRequestId '
        'reopened=${updatedOther.id} backups=${backups.length} '
        'penalisedReliability=$penalisedScore',
      );

      return RideCancelResult(
        confirmation: updatedConfirmation,
        cancelledRequest: updatedCancelling,
        reopenedRequest: updatedOther,
        backupMatches: backups,
      );
    });

    return result;
  }

  // ----------------- helpers -----------------

  Future<List<RideRequest>> _fetchCandidates(
    Session session,
    RideRequest request, {
    String? excludeUserName,
    Transaction? transaction,
  }) async {
    // DB-side pre-filter: available, same rideType, not same user, within a
    // coarse time window and bounding box. This avoids loading the whole table.
    final windowMinutes =
        request.flexibilityMinutes + 120; // generous upper bound
    final from = request.departureTime.subtract(
      Duration(minutes: windowMinutes),
    );
    final to = request.departureTime.add(Duration(minutes: windowMinutes));
    final latDelta = MatchConfig.boundingBoxDeltaDegrees;
    final lngDelta = MatchConfig.boundingBoxDeltaDegrees;

    final candidates = await RideRequest.db.find(
      session,
      where: (t) {
        var expr =
            t.status.equals(RideConstants.statusAvailable) &
            t.rideType.equals(request.rideType) &
            t.role.notEquals(request.role) &
            (t.departureTime >= from) &
            (t.departureTime <= to) &
            (t.pickupLatitude.between(
              request.pickupLatitude - latDelta,
              request.pickupLatitude + latDelta,
            )) &
            (t.pickupLongitude.between(
              request.pickupLongitude - lngDelta,
              request.pickupLongitude + lngDelta,
            )) &
            (t.dropLatitude.between(
              request.dropLatitude - latDelta,
              request.dropLatitude + latDelta,
            )) &
            (t.dropLongitude.between(
              request.dropLongitude - lngDelta,
              request.dropLongitude + lngDelta,
            ));
        // Exclude self by id when present.
        if (request.id != null) {
          expr = expr & t.id.notEquals(request.id!);
        }
        // Exclude same user.
        expr = expr & t.userName.notEquals(request.userName);
        if (excludeUserName != null) {
          expr = expr & t.userName.notEquals(excludeUserName);
        }
        return expr;
      },
      transaction: transaction,
    );

    // Defensive in-memory filter (same-user case-insensitive, self, cancelled partner).
    return candidates.where((c) {
      if (request.id != null && c.id == request.id) return false;
      if (c.userName.trim().toLowerCase() ==
          request.userName.trim().toLowerCase()) {
        return false;
      }
      if (excludeUserName != null &&
          c.userName.trim().toLowerCase() ==
              excludeUserName.trim().toLowerCase()) {
        return false;
      }
      if (c.status != RideConstants.statusAvailable) return false;
      if (c.role == request.role) return false;
      return true;
    }).toList();
  }

  void _validateRideRequest(RideRequest request) {
    if (request.userName.trim().isEmpty) {
      throw RideException(message: 'userName is required.');
    }
    if (request.pickupName.trim().isEmpty) {
      throw RideException(message: 'pickupName is required.');
    }
    if (request.dropName.trim().isEmpty) {
      throw RideException(message: 'dropName is required.');
    }

    final role = request.role.trim().toLowerCase();
    if (!RideConstants.allowedRoles.contains(role)) {
      throw RideException(
        message:
            'role must be one of: ${RideConstants.allowedRoles.join(', ')}.',
      );
    }

    final rideType = request.rideType.trim().toLowerCase();
    if (!RideConstants.allowedRideTypes.contains(rideType)) {
      throw RideException(
        message:
            'rideType must be one of: ${RideConstants.allowedRideTypes.join(', ')}.',
      );
    }

    _validateLatLng(request.pickupLatitude, request.pickupLongitude, 'pickup');
    _validateLatLng(request.dropLatitude, request.dropLongitude, 'drop');

    final departureUtc = request.departureTime.toUtc();
    final nowUtc = DateTime.now().toUtc();
    if (departureUtc.isBefore(nowUtc.subtract(const Duration(minutes: 1)))) {
      throw RideException(message: 'departureTime must not be in the past.');
    }

    if (request.flexibilityMinutes < 0) {
      throw RideException(message: 'flexibilityMinutes must be >= 0.');
    }
    if (request.maxDetourKm < 0) {
      throw RideException(message: 'maxDetourKm must be >= 0.');
    }
  }

  void _validateLatLng(double lat, double lng, String label) {
    if (lat < -90 || lat > 90) {
      throw RideException(
        message: '$label latitude must be between -90 and 90.',
      );
    }
    if (lng < -180 || lng > 180) {
      throw RideException(
        message: '$label longitude must be between -180 and 180.',
      );
    }
  }
}
