import 'dart:math' as math;

import 'package:linq_matching/linq_matching.dart' as engine;
import 'package:serverpod/serverpod.dart';

import 'generated/protocol.dart';

/// Canonical ride API used by the Flutter client.
///
/// The older `rideMatch` endpoint remains available for the existing app.
/// This endpoint uses the shared available/confirmed/cancelled contract and
/// delegates all ranking to Member 2's pure matching engine.
class RideEndpoint extends Endpoint {
  static const _defaultReliability = 80.0;
  static const _cancelPenalty = 5.0;

  final engine.MatchingService _matching = engine.MatchingService();

  // The demo Flutter build can exercise the API without an email provider.
  // _userId still rejects anonymous access outside development/test mode.
  @override
  bool get requireLogin => false;

  String _userId(Session session) {
    final id = session.authenticated?.userIdentifier;
    if (id == null || id.isEmpty) {
      if (pod.runMode == 'development' || pod.runMode == 'test') {
        return 'linq-smartmatch-local-demo';
      }
      throw StateError('Sign in to manage ride requests.');
    }
    return id;
  }

  engine.RideRequest _toEngine(RideRequest request) {
    return engine.RideRequest(
      id: request.id!,
      userName: request.userName,
      pickupName: request.pickupName,
      destinationName: request.dropName,
      pickupLat: request.pickupLatitude,
      pickupLng: request.pickupLongitude,
      destinationLat: request.dropLatitude,
      destinationLng: request.dropLongitude,
      departureTime: request.departureTime.toUtc(),
      flexibilityMinutes: request.flexibilityMinutes,
      maxDetourKm: request.maxDetourKm,
      rideType: engine.RideType.values.byName(request.rideType.name),
      isRecurring: request.recurring,
      status: request.status,
      completedRides: 0,
      cancelledRides: 0,
      noShows: 0,
    );
  }

  MatchResult _toProtocol(engine.MatchResult result) {
    return MatchResult(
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
  }

  void _validate(RideRequest request) {
    if (request.userName.trim().isEmpty || request.userName.length > 80) {
      throw ArgumentError('userName is required and must be at most 80 characters.');
    }
    if (request.role != 'driver' && request.role != 'passenger') {
      throw ArgumentError('role must be driver or passenger.');
    }
    if (request.pickupName.trim().isEmpty || request.dropName.trim().isEmpty) {
      throw ArgumentError('pickupName and dropName are required.');
    }
    _validateCoordinate(request.pickupLatitude, request.pickupLongitude, 'pickup');
    _validateCoordinate(request.dropLatitude, request.dropLongitude, 'drop');
    if (request.departureTime.toUtc().isBefore(DateTime.now().toUtc())) {
      throw ArgumentError('departureTime must be in the future.');
    }
    if (request.flexibilityMinutes < 0 || request.flexibilityMinutes > 120) {
      throw ArgumentError('flexibilityMinutes must be between 0 and 120.');
    }
    if (!request.maxDetourKm.isFinite ||
        request.maxDetourKm < 0 ||
        request.maxDetourKm > 100) {
      throw ArgumentError('maxDetourKm must be between 0 and 100 km.');
    }
  }

  void _validateCoordinate(double lat, double lng, String label) {
    if (!lat.isFinite || !lng.isFinite || lat < -90 || lat > 90) {
      throw ArgumentError('$label latitude must be between -90 and 90.');
    }
    if (lng < -180 || lng > 180) {
      throw ArgumentError('$label longitude must be between -180 and 180.');
    }
  }

  Future<double> _reliabilityFor(Session session, String userName) async {
    final history = await RideRequest.db.find(
      session,
      where: (t) => t.userName.equals(userName),
      orderBy: (t) => t.departureTime,
      limit: 1,
    );
    if (history.isNotEmpty) return history.last.reliabilityScore;
    const seeded = <String, double>{
      'Rahul': 88,
      'Kiran': 92,
      'Arjun': 84,
      'Meera': 95,
      'Sana': 79,
      'Vikram': 73,
    };
    return seeded[userName] ?? _defaultReliability;
  }

  /// Creates a request. Client id, status, owner and reliability are ignored.
  Future<RideRequest> createRideRequest(
    Session session,
    RideRequest request,
  ) async {
    final owner = _userId(session);
    _validate(request);
    final saved = await RideRequest.db.insertRow(
      session,
      RideRequest(
        ownerUserId: owner,
        userName: request.userName.trim(),
        role: request.role,
        pickupName: request.pickupName.trim(),
        destinationName: request.dropName.trim(),
        dropName: request.dropName.trim(),
        pickupLat: request.pickupLatitude,
        pickupLng: request.pickupLongitude,
        pickupLatitude: request.pickupLatitude,
        pickupLongitude: request.pickupLongitude,
        destinationLat: request.dropLatitude,
        destinationLng: request.dropLongitude,
        dropLatitude: request.dropLatitude,
        dropLongitude: request.dropLongitude,
        departureTime: request.departureTime.toUtc(),
        flexibilityMinutes: request.flexibilityMinutes,
        maxDetourKm: request.maxDetourKm,
        rideType: request.rideType,
        isRecurring: request.recurring,
        recurring: request.recurring,
        reliabilityScore: await _reliabilityFor(session, request.userName.trim()),
        status: 'available',
        completedRides: 0,
        cancelledRides: 0,
        noShows: 0,
        matchedRequestId: null,
        confirmedPartnerId: null,
        excludedRequestIds: null,
      ),
    );
    session.log('createRideRequest: requestId=${saved.id} role=${saved.role}');
    return saved;
  }

  Future<List<RideRequest>> getAvailableRideRequests(
    Session session, {
    String? role,
    String? rideType,
  }) {
    _userId(session);
    if (role != null && role != 'driver' && role != 'passenger') {
      throw ArgumentError('role must be driver or passenger.');
    }
    if (rideType != null && rideType != 'car' && rideType != 'bike') {
      throw ArgumentError('rideType must be car or bike.');
    }
    return RideRequest.db.find(
      session,
      where: (t) {
        var expression = t.status.equals('available');
        if (role != null) expression = expression & t.role.equals(role);
        if (rideType != null) {
          expression = expression & t.rideType.equals(RideType.values.byName(rideType));
        }
        return expression;
      },
      orderBy: (t) => t.departureTime,
      limit: 100,
    );
  }

  Future<List<RideRequest>> _candidates(
    Session session,
    RideRequest request,
    String owner, {
    int? excludeId,
  }) {
    final latDelta = _matching.config.maxPickupKm / 110.574;
    final lngDelta = latDelta /
        math.cos(request.pickupLatitude * math.pi / 180).abs().clamp(0.01, 1);
    final from = request.departureTime.subtract(
      Duration(minutes: request.flexibilityMinutes + 120),
    );
    final to = request.departureTime.add(
      Duration(minutes: request.flexibilityMinutes + 120),
    );
    return RideRequest.db.find(
      session,
      where: (t) {
        var expression = t.status.equals('available') &
            t.role.notEquals(request.role) &
            t.rideType.equals(request.rideType) &
            t.ownerUserId.notEquals(owner) &
            t.id.notEquals(request.id!) &
            (t.departureTime >= from) &
            (t.departureTime <= to) &
            (t.pickupLatitude >= request.pickupLatitude - latDelta) &
            (t.pickupLatitude <= request.pickupLatitude + latDelta) &
            (t.pickupLongitude >= request.pickupLongitude - lngDelta) &
            (t.pickupLongitude <= request.pickupLongitude + lngDelta);
        if (excludeId != null) expression = expression & t.id.notEquals(excludeId);
        return expression;
      },
      limit: 500,
    );
  }

  Future<RideRequest> _owned(
    Session session,
    int requestId,
    String owner, {
    Transaction? transaction,
  }) async {
    final request = await RideRequest.db.findById(
      session,
      requestId,
      transaction: transaction,
    );
    if (request == null || request.ownerUserId != owner) {
      throw StateError('Ride request not found.');
    }
    return request;
  }

  Future<List<MatchResult>> findMatches(
    Session session,
    int requestId,
  ) async {
    final owner = _userId(session);
    final request = await _owned(session, requestId, owner);
    if (request.status != 'available') {
      throw StateError('Only available requests can be matched.');
    }
    final candidates = await _candidates(session, request, owner);
    return _matching
        .findMatches(
          _toEngine(request),
          candidates.map(_toEngine).toList(),
          limit: 3,
        )
        .map(_toProtocol)
        .toList();
  }

  Future<RideRequest> confirmRide(
    Session session,
    int requestId,
    int candidateId,
  ) async {
    final owner = _userId(session);
    if (requestId == candidateId) {
      throw ArgumentError('A request cannot be matched with itself.');
    }
    return session.db.transaction((transaction) async {
      final request = await _owned(
        session,
        requestId,
        owner,
        transaction: transaction,
      );
      final candidate = await RideRequest.db.findById(
        session,
        candidateId,
        transaction: transaction,
      );
      if (candidate == null ||
          candidate.status != 'available' ||
          candidate.ownerUserId == owner ||
          candidate.role == request.role) {
        throw StateError('Candidate is no longer available.');
      }
      if (request.status != 'available') {
        throw StateError('Request is no longer available.');
      }
      if (!_matching.evaluate(_toEngine(request), _toEngine(candidate)).eligible) {
        throw StateError('Candidate is not a compatible match.');
      }
      final candidateUpdate = await RideRequest.db.updateWhere(
        session,
        where: (t) =>
            t.id.equals(candidateId) & t.status.equals('available'),
        columnValues: (t) => [
          t.status('confirmed'),
          t.matchedRequestId(requestId),
          t.confirmedPartnerId(requestId),
        ],
        transaction: transaction,
      );
      if (candidateUpdate.isEmpty) {
        throw StateError('Candidate was just booked by another request.');
      }
      final requestUpdate = await RideRequest.db.updateWhere(
        session,
        where: (t) =>
            t.id.equals(requestId) & t.status.equals('available'),
        columnValues: (t) => [
          t.status('confirmed'),
          t.matchedRequestId(candidateId),
          t.confirmedPartnerId(candidateId),
        ],
        transaction: transaction,
      );
      if (requestUpdate.isEmpty) {
        throw StateError('Request was just booked by another operation.');
      }
      session.log('confirmRide: requestId=$requestId candidateId=$candidateId');
      return requestUpdate.first;
    });
  }

  Future<RideRequest> cancelRide(
    Session session,
    int requestId,
  ) async {
    final owner = _userId(session);
    return session.db.transaction((transaction) async {
      final request = await _owned(
        session,
        requestId,
        owner,
        transaction: transaction,
      );
      if (request.status != 'confirmed') {
        throw StateError('Only a confirmed request can be cancelled.');
      }
      final partnerId = request.confirmedPartnerId ?? request.matchedRequestId;
      if (partnerId != null) {
        await RideRequest.db.updateWhere(
          session,
          where: (t) =>
              t.id.equals(partnerId) &
              t.status.equals('confirmed') &
              t.confirmedPartnerId.equals(requestId),
          columnValues: (t) => [
            t.status('available'),
            t.matchedRequestId(null),
            t.confirmedPartnerId(null),
          ],
          transaction: transaction,
        );
      }
      final cancelled = await RideRequest.db.updateWhere(
        session,
        where: (t) =>
            t.id.equals(requestId) &
            t.status.equals('confirmed'),
        columnValues: (t) => [
          t.status('cancelled'),
          t.matchedRequestId(null),
          t.confirmedPartnerId(null),
          t.reliabilityScore(
            (request.reliabilityScore - _cancelPenalty).clamp(0, 100),
          ),
        ],
        transaction: transaction,
      );
      if (cancelled.isEmpty) throw StateError('Request was already cancelled.');
      session.log('cancelRide: requestId=$requestId');
      return cancelled.first;
    });
  }

  Future<List<MatchResult>> getBackupMatches(
    Session session,
    int requestId,
    int cancelledPartnerId,
  ) async {
    final owner = _userId(session);
    final request = await _owned(session, requestId, owner);
    if (request.status != 'available') {
      throw StateError('Only an available request can receive backups.');
    }
    final candidates = await _candidates(
      session,
      request,
      owner,
      excludeId: cancelledPartnerId,
    );
    return _matching
        .findBackup(
          _toEngine(request),
          candidates.map(_toEngine).toList(),
          cancelledPartnerIds: {cancelledPartnerId},
          limit: 3,
        )
        .map(_toProtocol)
        .toList();
  }
}
