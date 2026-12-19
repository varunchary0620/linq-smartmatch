/// Matching-engine data classes.
///
/// IMPORTANT (merge): Member 1 owns the canonical RideRequest in Serverpod.
/// Field names here deliberately mirror docs/ride_request.spy.yaml so the
/// mapping in integration/ride_match_endpoint.dart.example is one-to-one.
enum RideType { car, bike }

class RideRequest {
  final int id;
  final String userName;
  final String pickupName;
  final String destinationName;
  final double pickupLat;
  final double pickupLng;
  final double destinationLat;
  final double destinationLng;
  final DateTime departureTime;
  final int flexibilityMinutes;
  final double maxDetourKm;
  final RideType rideType;
  final bool isRecurring;

  /// 'open' | 'confirmed' | 'cancelled'. Only 'open' requests can be matched.
  final String status;

  // Seeded reliability history (MVP).
  final int completedRides;
  final int cancelledRides;
  final int noShows;

  const RideRequest({
    required this.id,
    required this.userName,
    required this.pickupLat,
    required this.pickupLng,
    required this.destinationLat,
    required this.destinationLng,
    required this.departureTime,
    this.pickupName = '',
    this.destinationName = '',
    this.flexibilityMinutes = 10,
    this.maxDetourKm = 3.0,
    this.rideType = RideType.car,
    this.isRecurring = false,
    this.status = 'open',
    this.completedRides = 0,
    this.cancelledRides = 0,
    this.noShows = 0,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'userName': userName,
        'pickupName': pickupName,
        'destinationName': destinationName,
        'pickupLat': pickupLat,
        'pickupLng': pickupLng,
        'destinationLat': destinationLat,
        'destinationLng': destinationLng,
        'departureTime': departureTime.toIso8601String(),
        'flexibilityMinutes': flexibilityMinutes,
        'maxDetourKm': maxDetourKm,
        'rideType': rideType.name,
        'isRecurring': isRecurring,
        'status': status,
        'completedRides': completedRides,
        'cancelledRides': cancelledRides,
        'noShows': noShows,
      };

  factory RideRequest.fromJson(Map<String, dynamic> j) => RideRequest(
        id: j['id'] as int,
        userName: j['userName'] as String,
        pickupName: (j['pickupName'] as String?) ?? '',
        destinationName: (j['destinationName'] as String?) ?? '',
        pickupLat: (j['pickupLat'] as num).toDouble(),
        pickupLng: (j['pickupLng'] as num).toDouble(),
        destinationLat: (j['destinationLat'] as num).toDouble(),
        destinationLng: (j['destinationLng'] as num).toDouble(),
        departureTime: DateTime.parse(j['departureTime'] as String),
        flexibilityMinutes: (j['flexibilityMinutes'] as int?) ?? 10,
        maxDetourKm: ((j['maxDetourKm'] as num?) ?? 3.0).toDouble(),
        rideType: RideType.values.byName((j['rideType'] as String?) ?? 'car'),
        isRecurring: (j['isRecurring'] as bool?) ?? false,
        status: (j['status'] as String?) ?? 'open',
        completedRides: (j['completedRides'] as int?) ?? 0,
        cancelledRides: (j['cancelledRides'] as int?) ?? 0,
        noShows: (j['noShows'] as int?) ?? 0,
      );
}

class MatchResult {
  final int candidateId;
  final String candidateName;

  /// Final 0-100 compatibility score (0.35 Route + 0.25 Time + 0.20 Detour + 0.20 Reliability).
  final double score;
  final double routeScore;
  final double timeScore;
  final double detourScore;
  final double reliabilityScore;

  /// Estimated extra distance (km) for whoever adjusts their trip. Geographic approximation.
  final double detourKm;
  final int? detourBearerId; // request id of the person who takes the detour
  final double pickupDistanceKm;
  final double destinationDistanceKm;
  final int departureDiffMinutes;
  final bool partialRoute;
  final bool bothRecurring;

  /// false => rejected on a hard compatibility rule, never recommended.
  final bool eligible;
  final List<String> rejectionReasons;
  final String explanation;

  const MatchResult({
    required this.candidateId,
    required this.candidateName,
    required this.score,
    required this.routeScore,
    required this.timeScore,
    required this.detourScore,
    required this.reliabilityScore,
    required this.detourKm,
    required this.detourBearerId,
    required this.pickupDistanceKm,
    required this.destinationDistanceKm,
    required this.departureDiffMinutes,
    required this.partialRoute,
    required this.bothRecurring,
    required this.eligible,
    required this.rejectionReasons,
    required this.explanation,
  });

  Map<String, dynamic> toJson() => {
        'candidateId': candidateId,
        'candidateName': candidateName,
        'score': score,
        'routeScore': routeScore,
        'timeScore': timeScore,
        'detourScore': detourScore,
        'reliabilityScore': reliabilityScore,
        'detourKm': detourKm,
        'detourBearerId': detourBearerId,
        'pickupDistanceKm': pickupDistanceKm,
        'destinationDistanceKm': destinationDistanceKm,
        'departureDiffMinutes': departureDiffMinutes,
        'partialRoute': partialRoute,
        'bothRecurring': bothRecurring,
        'eligible': eligible,
        'rejectionReasons': rejectionReasons,
        'explanation': explanation,
      };
}
