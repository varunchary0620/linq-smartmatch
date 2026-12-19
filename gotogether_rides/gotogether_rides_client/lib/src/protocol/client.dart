/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:gotogether_rides_client/src/protocol/greetings/greeting.dart'
    as _ijjf2ul6;
import 'package:gotogether_rides_client/src/protocol/match_result.dart'
    as _i2eavyc4;
import 'package:gotogether_rides_client/src/protocol/ride_cancel_result.dart'
    as _i229upvn;
import 'package:gotogether_rides_client/src/protocol/ride_confirm_result.dart'
    as _i79t30xm;
import 'package:gotogether_rides_client/src/protocol/ride_request.dart'
    as _iyc4erek;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Ride matching API for LinQ SmartMatch (GoTogetherRides).
///
/// All methods validate input, never trust client-supplied reliability/status,
/// and use structured logging. Matching uses the swappable MatchingService.
/// {@category Endpoint}
class EndpointRide extends _isc.EndpointRef {
  EndpointRide(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ride';

  /// Submit a new ride request. Server sets reliabilityScore, status, createdAt.
  _ida.Future<_iyc4erek.RideRequest> createRideRequest(
    _iyc4erek.RideRequest request,
  ) => caller.callServerEndpoint<_iyc4erek.RideRequest>(
    'ride',
    'createRideRequest',
    {'request': request},
  );

  /// List available ride requests, with optional filters and pagination.
  _ida.Future<List<_iyc4erek.RideRequest>> getAvailableRideRequests({
    String? rideType,
    DateTime? from,
    DateTime? to,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_iyc4erek.RideRequest>>(
    'ride',
    'getAvailableRideRequests',
    {
      'rideType': rideType,
      'from': from,
      'to': to,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Find top matches for a request. DB pre-filters candidates, then the
  /// swappable MatchingService ranks and caps the result.
  _ida.Future<List<_i2eavyc4.MatchResult>> findMatches(int requestId) =>
      caller.callServerEndpoint<List<_i2eavyc4.MatchResult>>(
        'ride',
        'findMatches',
        {'requestId': requestId},
      );

  /// Confirm a ride between a passenger request and a driver request.
  /// Transactional + row-locked to prevent double booking.
  _ida.Future<_i79t30xm.RideConfirmResult> confirmRide(
    int requestId,
    int candidateId,
  ) => caller.callServerEndpoint<_i79t30xm.RideConfirmResult>(
    'ride',
    'confirmRide',
    {
      'requestId': requestId,
      'candidateId': candidateId,
    },
  );

  /// DEV ONLY: seed demo data (idempotent). Disabled outside development.
  _ida.Future<String> seedDemoData() => caller.callServerEndpoint<String>(
    'ride',
    'seedDemoData',
    {},
  );

  /// Cancel a confirmed ride. Applies reliability penalty to the cancelling
  /// user, reopens the other side, and returns ranked backup recommendations
  /// that exclude the cancelled partner.
  _ida.Future<_i229upvn.RideCancelResult> cancelRide(
    int confirmedRideId,
    int cancelledByRequestId,
  ) => caller.callServerEndpoint<_i229upvn.RideCancelResult>(
    'ride',
    'cancelRide',
    {
      'confirmedRideId': confirmedRideId,
      'cancelledByRequestId': cancelledByRequestId,
    },
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ijjf2ul6.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ijjf2ul6.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointRide ride = EndpointRide(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'ride': ride,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
