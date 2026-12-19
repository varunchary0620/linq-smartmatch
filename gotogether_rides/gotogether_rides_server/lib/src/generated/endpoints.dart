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
import 'package:gotogether_rides_server/src/generated/ride_request.dart'
    as _iv9oop03;
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/ride_endpoint.dart' as _irslfrr6;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'ride': _irslfrr6.RideEndpoint()
        ..initialize(
          server,
          'ride',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['ride'] = _is.EndpointConnector(
      name: 'ride',
      endpoint: endpoints['ride']!,
      methodConnectors: {
        'createRideRequest': _is.MethodConnector(
          name: 'createRideRequest',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iv9oop03.RideRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint)
                  .createRideRequest(
                    session,
                    params['request'],
                  ),
        ),
        'getAvailableRideRequests': _is.MethodConnector(
          name: 'getAvailableRideRequests',
          params: {
            'rideType': _is.ParameterDescription(
              name: 'rideType',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'from': _is.ParameterDescription(
              name: 'from',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'to': _is.ParameterDescription(
              name: 'to',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint)
                  .getAvailableRideRequests(
                    session,
                    rideType: params['rideType'],
                    from: params['from'],
                    to: params['to'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'findMatches': _is.MethodConnector(
          name: 'findMatches',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).findMatches(
                    session,
                    params['requestId'],
                  ),
        ),
        'confirmRide': _is.MethodConnector(
          name: 'confirmRide',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'candidateId': _is.ParameterDescription(
              name: 'candidateId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).confirmRide(
                    session,
                    params['requestId'],
                    params['candidateId'],
                  ),
        ),
        'seedDemoData': _is.MethodConnector(
          name: 'seedDemoData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _irslfrr6.RideEndpoint)
                  .seedDemoData(session),
        ),
        'cancelRide': _is.MethodConnector(
          name: 'cancelRide',
          params: {
            'confirmedRideId': _is.ParameterDescription(
              name: 'confirmedRideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'cancelledByRequestId': _is.ParameterDescription(
              name: 'cancelledByRequestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _irslfrr6.RideEndpoint).cancelRide(
                    session,
                    params['confirmedRideId'],
                    params['cancelledByRequestId'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
