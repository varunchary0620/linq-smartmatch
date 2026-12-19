import 'dart:math' as math;

import 'package:linq_matching/linq_matching.dart' as engine;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Authenticated ride matching API.
///
/// The matching engine is deliberately a separate, pure-Dart package so the
/// scoring contract can be tested without Serverpod or Flutter.
class RideMatchEndpoint extends Endpoint {
  static const _demoOwner = 'linq-smartmatch-demo';

  final engine.MatchingService _matching = engine.MatchingService();

  // Development demo mode can exercise the complete app without an email
  // provider. Production still rejects unauthenticated requests in _userId.
  @override
  bool get requireLogin => false;

  String _userId(Session session) {
    final userId = session.authenticated?.userIdentifier;
    if (userId == null || userId.isEmpty) {
      if (pod.runMode == 'development' || pod.runMode == 'test') {
        return 'linq-smartmatch-local-demo';
      }
      throw StateError('Sign in to manage ride requests.');
    }
    return userId;
  }

  engine.RideRequest _toEngine(RideRequest request) => engine.RideRequest(
    id: request.id!,
    userName: request.userName,
    pickupName: request.pickupName,
    destinationName: request.destinationName,
    pickupLat: request.pickupLat,
    pickupLng: request.pickupLng,
    destinationLat: request.destinationLat,
    destinationLng: request.destinationLng,
    departureTime: request.departureTime,
    flexibilityMinutes: request.flexibilityMinutes,
    maxDetourKm: request.maxDetourKm,
    rideType: engine.RideType.values.byName(request.rideType.name),
    isRecurring: request.isRecurring,
    status: request.status,
    completedRides: request.completedRides,
    cancelledRides: request.cancelledRides,
    noShows: request.noShows,
  );

  MatchResult _toProtocol(engine.MatchResult result) => MatchResult(
    candidateId: result.candidateId,
    candidateName: result.candidateName,
    matchScore: result.score,
    score: result.score,
    routeScore: result.routeScore,
    timeScore: result.timeScore,
    detourScore: result.detourScore,
    reliabilityScore: result.reliabilityScore,
    detourKm: result.detourKm,
    estimatedDetourKm: result.detourKm,
    detourBearerId: result.detourBearerId,
    pickupDistanceKm: result.pickupDistanceKm,
    destinationDistanceKm: result.destinationDistanceKm,
    departureDiffMinutes: result.departureDiffMinutes,
    partialRoute: result.partialRoute,
    bothRecurring: result.bothRecurring,
    eligible: result.eligible,
    rejectionReasons: result.rejectionReasons,
    explanation: result.explanation,
  );

  Future<RideRequest> _ownedRequest(
    Session session,
    int requestId,
    String userId, {
    Transaction? transaction,
  }) async {
    final request = await RideRequest.db.findById(
      session,
      requestId,
      transaction: transaction,
    );
    if (request == null || request.ownerUserId != userId) {
      throw StateError('Ride request not found.');
    }
    return request;
  }

  Future<List<RideRequest>> _candidatePool(
    Session session,
    RideRequest request,
    String ownerUserId,
  ) {
    // Use an indexed bounding box before doing CPU-side Haversine and route
    // scoring. The engine still applies the exact distance rejection.
    final radiusKm = _matching.config.maxPickupKm;
    final latOffset = radiusKm / 110.574;
    final longitudeScale = 111.32 * math.cos(request.pickupLat * math.pi / 180);
    final lonOffset =
        radiusKm / longitudeScale.abs().clamp(0.01, double.infinity);
    return RideRequest.db.find(
      session,
      where: (t) =>
          t.status.equals('open') &
          t.id.notEquals(request.id!) &
          t.ownerUserId.notEquals(ownerUserId) &
          (t.pickupLat >= request.pickupLat - latOffset) &
          (t.pickupLat <= request.pickupLat + latOffset) &
          (t.pickupLng >= request.pickupLng - lonOffset) &
          (t.pickupLng <= request.pickupLng + lonOffset),
      limit: 500,
    );
  }

  void _validateDraft(RideRequestDraft draft) {
    if (draft.userName.trim().isEmpty || draft.userName.length > 80) {
      throw ArgumentError('Add a display name up to 80 characters.');
    }
    if (draft.pickupName.trim().isEmpty ||
        draft.destinationName.trim().isEmpty ||
        draft.pickupName.length > 120 ||
        draft.destinationName.length > 120) {
      throw ArgumentError('Pickup and destination names are required.');
    }
    bool validCoordinates(double lat, double lng) =>
        lat.isFinite &&
        lng.isFinite &&
        lat >= -90 &&
        lat <= 90 &&
        lng >= -180 &&
        lng <= 180;
    if (!validCoordinates(draft.pickupLat, draft.pickupLng) ||
        !validCoordinates(draft.destinationLat, draft.destinationLng)) {
      throw ArgumentError('Pickup and destination coordinates are invalid.');
    }
    if (draft.flexibilityMinutes < 0 || draft.flexibilityMinutes > 120) {
      throw ArgumentError(
        'Time flexibility must be between 0 and 120 minutes.',
      );
    }
    if (!draft.maxDetourKm.isFinite ||
        draft.maxDetourKm < 0 ||
        draft.maxDetourKm > 100) {
      throw ArgumentError('Maximum detour must be between 0 and 100 km.');
    }
    if (draft.departureTime.isBefore(DateTime.now())) {
      throw ArgumentError('Departure time must be in the future.');
    }
  }

  /// Creates an open request for the signed-in user. Owner and status are
  /// always assigned on the server; the client cannot spoof them.
  Future<RideRequest> createRequest(
    Session session,
    RideRequestDraft draft,
  ) async {
    final ownerUserId = _userId(session);
    _validateDraft(draft);

    return RideRequest.db.insertRow(
      session,
      RideRequest(
        ownerUserId: ownerUserId,
        userName: draft.userName.trim(),
        role: 'passenger',
        pickupName: draft.pickupName.trim(),
        destinationName: draft.destinationName.trim(),
        dropName: draft.destinationName.trim(),
        pickupLat: draft.pickupLat,
        pickupLng: draft.pickupLng,
        pickupLatitude: draft.pickupLat,
        pickupLongitude: draft.pickupLng,
        destinationLat: draft.destinationLat,
        destinationLng: draft.destinationLng,
        dropLatitude: draft.destinationLat,
        dropLongitude: draft.destinationLng,
        departureTime: draft.departureTime.toUtc(),
        flexibilityMinutes: draft.flexibilityMinutes,
        maxDetourKm: draft.maxDetourKm,
        rideType: draft.rideType,
        isRecurring: draft.isRecurring,
        recurring: draft.isRecurring,
        reliabilityScore: 80,
        status: 'open',
        completedRides: 0,
        cancelledRides: 0,
        noShows: 0,
        confirmedPartnerId: null,
      ),
    );
  }

  /// Lists only requests owned by the signed-in user.
  Future<List<RideRequest>> listMyRequests(Session session) {
    final ownerUserId = _userId(session);
    return RideRequest.db.find(
      session,
      where: (t) => t.ownerUserId.equals(ownerUserId),
      orderBy: (t) => t.departureTime.desc(),
      limit: 100,
    );
  }

  Future<List<MatchResult>> findMatches(Session session, int requestId) async {
    final ownerUserId = _userId(session);
    final request = await _ownedRequest(session, requestId, ownerUserId);
    if (request.status != 'open') {
      throw StateError('Only open ride requests can be matched.');
    }
    final candidates = await _candidatePool(session, request, ownerUserId);
    return _matching
        .findMatches(
          _toEngine(request),
          candidates.map(_toEngine).toList(),
          excludeIds: (request.excludedRequestIds ?? <int>[]).toSet(),
        )
        .map(_toProtocol)
        .toList();
  }

  Future<List<MatchResult>> evaluateAll(
    Session session,
    int requestId,
  ) async {
    final ownerUserId = _userId(session);
    final request = await _ownedRequest(session, requestId, ownerUserId);
    final candidates = await _candidatePool(session, request, ownerUserId);
    return _matching
        .evaluateAll(
          _toEngine(request),
          candidates.map(_toEngine).toList(),
          excludeIds: (request.excludedRequestIds ?? <int>[]).toSet(),
        )
        .map(_toProtocol)
        .toList();
  }

  /// Atomically claims both open requests so concurrent confirms cannot
  /// double-book either participant.
  Future<RideRequest> confirmRide(
    Session session,
    int requestId,
    int partnerRequestId,
  ) async {
    final ownerUserId = _userId(session);
    if (requestId == partnerRequestId) {
      throw ArgumentError('A request cannot be matched with itself.');
    }

    return session.db.transaction((transaction) async {
      final request = await _ownedRequest(
        session,
        requestId,
        ownerUserId,
        transaction: transaction,
      );
      final partner = await RideRequest.db.findById(
        session,
        partnerRequestId,
        transaction: transaction,
      );
      if (partner == null ||
          partner.ownerUserId == ownerUserId ||
          partner.status != 'open') {
        throw StateError('That ride is no longer available.');
      }
      if (request.status != 'open') {
        throw StateError('Your ride request is no longer open.');
      }
      if ((request.excludedRequestIds ?? const <int>[]).contains(
            partnerRequestId,
          ) ||
          !_matching
              .evaluate(_toEngine(request), _toEngine(partner))
              .eligible) {
        throw StateError('That rider is no longer a compatible match.');
      }

      final claimedPartner = await RideRequest.db.updateWhere(
        session,
        where: (t) => t.id.equals(partnerRequestId) & t.status.equals('open'),
        columnValues: (t) => [
          t.status('confirmed'),
          t.matchedRequestId(requestId),
        ],
        transaction: transaction,
      );
      if (claimedPartner.isEmpty) {
        throw StateError('That ride was just matched with someone else.');
      }

      final claimedRequest = await RideRequest.db.updateWhere(
        session,
        where: (t) =>
            t.id.equals(requestId) &
            t.ownerUserId.equals(ownerUserId) &
            t.status.equals('open'),
        columnValues: (t) => [
          t.status('confirmed'),
          t.matchedRequestId(partnerRequestId),
        ],
        transaction: transaction,
      );
      if (claimedRequest.isEmpty) {
        throw StateError('Your ride request is no longer open.');
      }

      return claimedRequest.first;
    });
  }

  /// Cancels the current pairing, records the cancelled partner to prevent an
  /// immediate re-match, and returns the best available alternatives.
  Future<List<MatchResult>> cancelPartner(
    Session session,
    int requestId,
  ) async {
    final ownerUserId = _userId(session);
    if (pod.runMode == 'production') {
      throw StateError(
        'Partner-cancellation simulation is disabled in production.',
      );
    }
    return session.db.transaction((transaction) async {
      final request = await _ownedRequest(
        session,
        requestId,
        ownerUserId,
        transaction: transaction,
      );
      final partnerId = request.matchedRequestId;
      if (request.status != 'confirmed' || partnerId == null) {
        throw StateError('No confirmed partner to cancel.');
      }

      final partner = await RideRequest.db.findById(
        session,
        partnerId,
        transaction: transaction,
      );
      if (partner == null || partner.status != 'confirmed') {
        throw StateError('The matched ride is no longer available.');
      }
      final cancelledPartner = await RideRequest.db.updateWhere(
        session,
        where: (t) =>
            t.id.equals(partnerId) &
            t.status.equals('confirmed') &
            t.cancelledRides.equals(partner.cancelledRides),
        columnValues: (t) => [
          t.status('cancelled'),
          t.cancelledRides(partner.cancelledRides + 1),
        ],
        transaction: transaction,
      );
      if (cancelledPartner.isEmpty) {
        throw StateError('The matched ride is no longer available.');
      }

      final excluded = {...?request.excludedRequestIds, partnerId}.toList();
      final reopened = await RideRequest.db.updateWhere(
        session,
        where: (t) =>
            t.id.equals(requestId) &
            t.ownerUserId.equals(ownerUserId) &
            t.status.equals('confirmed'),
        columnValues: (t) => [
          t.status('open'),
          t.matchedRequestId(null),
          t.excludedRequestIds(excluded),
        ],
        transaction: transaction,
      );
      if (reopened.isEmpty) {
        throw StateError('Your ride request is no longer confirmed.');
      }

      final candidates = await _candidatePool(
        session,
        reopened.first,
        ownerUserId,
      );
      return _matching
          .findBackup(
            _toEngine(reopened.first),
            candidates.map(_toEngine).toList(),
            cancelledPartnerIds: excluded.toSet(),
            limit: 3,
          )
          .map(_toProtocol)
          .toList();
    });
  }

  /// Lets a rider safely end a confirmed pairing. Both requests are reopened,
  /// the pair is excluded for both users, and no cancellation is attributed to
  /// either person.
  Future<List<MatchResult>> cancelMatch(
    Session session,
    int requestId,
  ) async {
    final ownerUserId = _userId(session);
    return session.db.transaction((transaction) async {
      final request = await _ownedRequest(
        session,
        requestId,
        ownerUserId,
        transaction: transaction,
      );
      final partnerId = request.matchedRequestId;
      if (request.status != 'confirmed' || partnerId == null) {
        throw StateError('No confirmed match to end.');
      }
      final partner = await RideRequest.db.findById(
        session,
        partnerId,
        transaction: transaction,
      );
      if (partner == null ||
          partner.ownerUserId == ownerUserId ||
          partner.status != 'confirmed' ||
          partner.matchedRequestId != requestId) {
        throw StateError('The confirmed match is no longer available.');
      }

      final requestExcluded = {
        ...?request.excludedRequestIds,
        partnerId,
      }.toList();
      final partnerExcluded = {
        ...?partner.excludedRequestIds,
        requestId,
      }.toList();

      final reopenedPartner = await RideRequest.db.updateWhere(
        session,
        where: (t) =>
            t.id.equals(partnerId) &
            t.status.equals('confirmed') &
            t.matchedRequestId.equals(requestId),
        columnValues: (t) => [
          t.status('open'),
          t.matchedRequestId(null),
          t.excludedRequestIds(partnerExcluded),
        ],
        transaction: transaction,
      );
      if (reopenedPartner.isEmpty) {
        throw StateError('The confirmed match is no longer available.');
      }

      final reopenedRequest = await RideRequest.db.updateWhere(
        session,
        where: (t) =>
            t.id.equals(requestId) &
            t.ownerUserId.equals(ownerUserId) &
            t.status.equals('confirmed') &
            t.matchedRequestId.equals(partnerId),
        columnValues: (t) => [
          t.status('open'),
          t.matchedRequestId(null),
          t.excludedRequestIds(requestExcluded),
        ],
        transaction: transaction,
      );
      if (reopenedRequest.isEmpty) {
        throw StateError('Your confirmed match is no longer available.');
      }

      final candidates = await _candidatePool(
        session,
        reopenedRequest.first,
        ownerUserId,
      );
      return _matching
          .findBackup(
            _toEngine(reopenedRequest.first),
            candidates.map(_toEngine).toList(),
            cancelledPartnerIds: requestExcluded.toSet(),
            limit: 3,
          )
          .map(_toProtocol)
          .toList();
    });
  }

  /// Adds a fixed set of clearly-labeled demo candidates once. Production
  /// servers refuse this endpoint so sample accounts never enter live matching.
  Future<int> seedDemoData(Session session) async {
    _userId(session);
    if (pod.runMode == 'production') {
      throw StateError('Demo data seeding is disabled in production.');
    }
    final existing = await RideRequest.db.find(
      session,
      where: (t) => t.ownerUserId.equals(_demoOwner),
      limit: 1,
    );
    if (existing.isNotEmpty) return 0;

    const destinationLat = 17.4401;
    const destinationLng = 78.3489;
    final demoDeparture = DateTime.now().toUtc().add(const Duration(hours: 2));
    final samples = <engine.RideRequest>[
      engine.RideRequest(
        id: 1,
        userName: 'Kiran · demo',
        pickupName: 'SR Nagar',
        destinationName: 'Gachibowli',
        pickupLat: 17.4417,
        pickupLng: 78.4437,
        destinationLat: destinationLat,
        destinationLng: destinationLng,
        departureTime: demoDeparture.add(const Duration(minutes: 15)),
        flexibilityMinutes: 15,
        maxDetourKm: 5,
        completedRides: 45,
        cancelledRides: 2,
      ),
      engine.RideRequest(
        id: 2,
        userName: 'Arjun · demo',
        pickupName: 'Moosapet',
        destinationName: 'Gachibowli',
        pickupLat: 17.4640,
        pickupLng: 78.4260,
        destinationLat: destinationLat,
        destinationLng: destinationLng,
        departureTime: demoDeparture,
        flexibilityMinutes: 15,
        maxDetourKm: 5,
        completedRides: 18,
        cancelledRides: 3,
      ),
      engine.RideRequest(
        id: 3,
        userName: 'Priya · demo',
        pickupName: 'Begumpet',
        destinationName: 'Hitech City',
        pickupLat: 17.4440,
        pickupLng: 78.4640,
        destinationLat: 17.4435,
        destinationLng: 78.3772,
        departureTime: demoDeparture.add(const Duration(minutes: 5)),
        flexibilityMinutes: 15,
        maxDetourKm: 5,
        completedRides: 60,
        cancelledRides: 2,
      ),
      engine.RideRequest(
        id: 4,
        userName: 'Sana · demo',
        pickupName: 'Secunderabad',
        destinationName: 'Gachibowli',
        pickupLat: 17.4399,
        pickupLng: 78.4983,
        destinationLat: destinationLat,
        destinationLng: destinationLng,
        departureTime: demoDeparture,
        flexibilityMinutes: 15,
        maxDetourKm: 5,
      ),
      engine.RideRequest(
        id: 5,
        userName: 'Vikram · demo',
        pickupName: 'Ameerpet',
        destinationName: 'Gachibowli',
        pickupLat: 17.4375,
        pickupLng: 78.4483,
        destinationLat: destinationLat,
        destinationLng: destinationLng,
        departureTime: demoDeparture,
        flexibilityMinutes: 15,
        maxDetourKm: 5,
        rideType: engine.RideType.bike,
      ),
      engine.RideRequest(
        id: 6,
        userName: 'Neha · demo',
        pickupName: 'Ameerpet',
        destinationName: 'Gachibowli',
        pickupLat: 17.4375,
        pickupLng: 78.4483,
        destinationLat: destinationLat,
        destinationLng: destinationLng,
        departureTime: demoDeparture.add(const Duration(hours: 3)),
        flexibilityMinutes: 15,
        maxDetourKm: 5,
      ),
      engine.RideRequest(
        id: 7,
        userName: 'Dev · demo',
        pickupName: 'Ameerpet',
        destinationName: 'Gachibowli',
        pickupLat: 17.4375,
        pickupLng: 78.4483,
        destinationLat: destinationLat,
        destinationLng: destinationLng,
        departureTime: demoDeparture,
        flexibilityMinutes: 15,
        maxDetourKm: 5,
        completedRides: 2,
        cancelledRides: 8,
        noShows: 4,
      ),
    ];

    await RideRequest.db.insert(
      session,
      samples
          .map(
            (sample) => RideRequest(
              ownerUserId: _demoOwner,
              userName: sample.userName,
              role: 'driver',
              pickupName: sample.pickupName,
              destinationName: sample.destinationName,
              dropName: sample.destinationName,
              pickupLat: sample.pickupLat,
              pickupLng: sample.pickupLng,
              pickupLatitude: sample.pickupLat,
              pickupLongitude: sample.pickupLng,
              destinationLat: sample.destinationLat,
              destinationLng: sample.destinationLng,
              dropLatitude: sample.destinationLat,
              dropLongitude: sample.destinationLng,
              departureTime: sample.departureTime.toUtc(),
              flexibilityMinutes: sample.flexibilityMinutes,
              maxDetourKm: sample.maxDetourKm,
              rideType: RideType.values.byName(sample.rideType.name),
              isRecurring: sample.isRecurring,
              recurring: sample.isRecurring,
              reliabilityScore: 80,
              status: 'open',
              completedRides: sample.completedRides,
              cancelledRides: sample.cancelledRides,
              noShows: sample.noShows,
              confirmedPartnerId: null,
            ),
          )
          .toList(),
    );
    return samples.length;
  }
}
