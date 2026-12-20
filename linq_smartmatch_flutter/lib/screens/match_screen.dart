import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:linq_smartmatch_client/linq_smartmatch_client.dart';

import '../client.dart';

const _demoMode = bool.fromEnvironment(
  'SMARTMATCH_DEMO',
  defaultValue: false,
);

class _Place {
  const _Place(
    this.name,
    this.latitude,
    this.longitude, {
    this.details = '',
  });

  final String name;
  final double latitude;
  final double longitude;
  final String details;

  String get displayName => details.isEmpty ? name : '$name, $details';
}

const _places = <_Place>[
  _Place('Ameerpet', 17.4375, 78.4483),
  _Place('SR Nagar', 17.4417, 78.4437),
  _Place('Madhapur', 17.4485, 78.3908),
  _Place('Hitech City', 17.4435, 78.3772),
  _Place('Gachibowli', 17.4401, 78.3489),
  _Place('Begumpet', 17.4440, 78.4640),
  _Place('Secunderabad', 17.4399, 78.4983),
  _Place('Moosapet', 17.4640, 78.4260),
];

String _demoPhoneFor(String name) {
  const numbers = <String, String>{
    'Kiran': '+91 90000 00001',
    'Meera': '+91 90000 00002',
    'Arjun': '+91 90000 00003',
    'Sana': '+91 90000 00004',
    'Vikram': '+91 90000 00005',
    'Neha': '+91 90000 00006',
  };
  return numbers[name] ?? '+91 90000 00099';
}

List<RideRequest> _demoRiders() {
  final departure = DateTime.now().toUtc().add(const Duration(hours: 2));
  const destinationLat = 17.4401;
  const destinationLng = 78.3489;
  const samples =
      <
        ({
          String name,
          String pickup,
          double lat,
          double lng,
          int reliability,
          int minutes,
        })
      >[
        (
          name: 'Kiran',
          pickup: 'SR Nagar',
          lat: 17.4417,
          lng: 78.4437,
          reliability: 92,
          minutes: 0,
        ),
        (
          name: 'Meera',
          pickup: 'Ameerpet',
          lat: 17.4375,
          lng: 78.4483,
          reliability: 95,
          minutes: 5,
        ),
        (
          name: 'Arjun',
          pickup: 'Moosapet',
          lat: 17.4640,
          lng: 78.4260,
          reliability: 84,
          minutes: -5,
        ),
        (
          name: 'Sana',
          pickup: 'Begumpet',
          lat: 17.4440,
          lng: 78.4640,
          reliability: 79,
          minutes: 8,
        ),
        (
          name: 'Vikram',
          pickup: 'Ameerpet',
          lat: 17.4375,
          lng: 78.4483,
          reliability: 73,
          minutes: 12,
        ),
        (
          name: 'Neha',
          pickup: 'Madhapur',
          lat: 17.4485,
          lng: 78.3908,
          reliability: 88,
          minutes: -10,
        ),
      ];
  return [
    for (var i = 0; i < samples.length; i++)
      RideRequest(
        id: 900 + i,
        ownerUserId: 'demo-rider-$i',
        userName: samples[i].name,
        role: 'driver',
        pickupName: samples[i].pickup,
        destinationName: 'Gachibowli',
        dropName: 'Gachibowli',
        pickupLat: samples[i].lat,
        pickupLng: samples[i].lng,
        pickupLatitude: samples[i].lat,
        pickupLongitude: samples[i].lng,
        destinationLat: destinationLat,
        destinationLng: destinationLng,
        dropLatitude: destinationLat,
        dropLongitude: destinationLng,
        departureTime: departure.add(
          Duration(minutes: samples[i].minutes),
        ),
        flexibilityMinutes: 15,
        maxDetourKm: 5,
        rideType: RideType.car,
        isRecurring: false,
        recurring: false,
        reliabilityScore: samples[i].reliability.toDouble(),
        status: 'open',
        completedRides: 20 + i * 5,
        cancelledRides: i,
        noShows: 0,
      ),
  ];
}

class MatchScreen extends StatefulWidget {
  const MatchScreen({super.key, this.onSignOut});

  final Future<void> Function()? onSignOut;

  @override
  State<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends State<MatchScreen> {
  final _nameController = TextEditingController();
  final _pickupLatController = TextEditingController();
  final _pickupLngController = TextEditingController();
  final _destinationLatController = TextEditingController();
  final _destinationLngController = TextEditingController();

  _Place? _pickupPlace = _places.first;
  _Place? _destinationPlace = _places[4];
  String _pickupText = 'Ameerpet';
  String _destinationText = 'Gachibowli';
  DateTime _departure = DateTime.now().add(const Duration(hours: 2));
  double _flexibility = 15;
  double _maxDetour = 5;
  RideType _rideType = RideType.car;
  bool _recurring = false;
  bool _useCoordinates = false;
  bool _showRejected = false;
  bool _busy = false;

  List<RideRequest> _requests = [];
  RideRequest? _activeRequest;
  List<MatchResult> _matches = [];
  List<MatchResult> _rejected = [];
  String? _error;
  String? _notice;

  @override
  void initState() {
    super.initState();
    _loadRequests();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _pickupLatController.dispose();
    _pickupLngController.dispose();
    _destinationLatController.dispose();
    _destinationLngController.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
      _notice = null;
    });
    try {
      await action();
    } catch (error) {
      if (mounted) setState(() => _error = _friendlyError(error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _friendlyError(Object error) {
    final text = error.toString().replaceFirst('Exception: ', '');
    return text.length > 220 ? '${text.substring(0, 217)}…' : text;
  }

  Future<void> _loadRequests() async {
    if (_demoMode) {
      setState(() {
        _requests = _demoRiders();
        _notice =
            'Live demo marketplace: ${_requests.length} riders available.';
      });
      return;
    }
    await _run(() async {
      final requests = await client.rideMatch.listMyRequests();
      if (!mounted) return;
      setState(() {
        _requests = requests;
        if (_activeRequest != null) {
          _activeRequest = requests
              .where((r) => r.id == _activeRequest!.id)
              .firstOrNull;
        }
      });
    });
  }

  double _coordinate(TextEditingController controller, double fallback) {
    if (!_useCoordinates) return fallback;
    final parsed = double.tryParse(controller.text.trim());
    if (parsed == null || !parsed.isFinite) {
      throw const FormatException('Enter valid latitude and longitude values.');
    }
    return parsed;
  }

  Future<_Place?> _resolveTypedPlace(String query) async {
    final text = query.trim();
    if (text.isEmpty) return null;
    final coordinateParts = text.split(RegExp(r'\s*,\s*'));
    if (coordinateParts.length == 2) {
      final latitude = double.tryParse(coordinateParts[0]);
      final longitude = double.tryParse(coordinateParts[1]);
      if (latitude != null &&
          longitude != null &&
          latitude >= -90 &&
          latitude <= 90 &&
          longitude >= -180 &&
          longitude <= 180) {
        return _Place(text, latitude, longitude);
      }
    }
    final normalized = text.toLowerCase();
    final local = _places
        .where(
          (place) =>
              place.name.toLowerCase() == normalized ||
              place.displayName.toLowerCase() == normalized,
        )
        .firstOrNull;
    if (local != null) return local;

    final response = await http
        .get(
          Uri.https('photon.komoot.io', '/api/', {
            'q': text,
            'limit': '1',
            'lang': 'en',
          }),
          headers: const {'Accept': 'application/json'},
        )
        .timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) return null;

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final features = body['features'] as List<dynamic>? ?? const [];
    for (final feature in features) {
      if (feature is! Map<String, dynamic>) continue;
      final geometry = feature['geometry'] as Map<String, dynamic>?;
      final coordinates = geometry?['coordinates'] as List<dynamic>?;
      final properties = feature['properties'] as Map<String, dynamic>?;
      if (coordinates == null || coordinates.length < 2 || properties == null) {
        continue;
      }
      final longitude = (coordinates[0] as num).toDouble();
      final latitude = (coordinates[1] as num).toDouble();
      final name =
          (properties['name'] ?? properties['street'] ?? properties['city'])
              ?.toString()
              .trim();
      if (name == null ||
          name.isEmpty ||
          !latitude.isFinite ||
          !longitude.isFinite ||
          latitude < -90 ||
          latitude > 90 ||
          longitude < -180 ||
          longitude > 180) {
        continue;
      }
      final details = <String>[
        properties['city']?.toString() ??
            properties['district']?.toString() ??
            properties['locality']?.toString() ??
            '',
        properties['state']?.toString() ?? '',
        properties['country']?.toString() ?? '',
      ].where((part) => part.isNotEmpty).toSet().join(', ');
      return _Place(
        name,
        latitude,
        longitude,
        details: details,
      );
    }

    // Photon is the primary search provider. Nominatim is a fallback for
    // manually entered addresses when Photon has no matching result.
    try {
      final fallbackResponse = await http
          .get(
            Uri.https('nominatim.openstreetmap.org', '/search', {
              'q': text,
              'format': 'jsonv2',
              'limit': '1',
            }),
            headers: const {
              'Accept': 'application/json',
              'Accept-Language': 'en',
            },
          )
          .timeout(const Duration(seconds: 10));
      if (fallbackResponse.statusCode == 200) {
        final results = jsonDecode(fallbackResponse.body) as List<dynamic>;
        if (results.isNotEmpty && results.first is Map<String, dynamic>) {
          final result = results.first as Map<String, dynamic>;
          final latitude = double.tryParse('${result['lat']}');
          final longitude = double.tryParse('${result['lon']}');
          if (latitude != null && longitude != null) {
            return _Place(
              (result['display_name'] ?? text).toString(),
              latitude,
              longitude,
            );
          }
        }
      }
    } catch (_) {
      // The caller shows the normal location-not-found message if both
      // geocoders are unavailable.
    }
    return null;
  }

  bool _selectionMatchesText(_Place? place, String text) {
    if (place == null) return false;
    final normalizedText = text.trim().toLowerCase();
    return normalizedText == place.name.toLowerCase() ||
        normalizedText == place.displayName.toLowerCase();
  }

  Future<void> _createAndMatch() async {
    await _run(() async {
      // A visible edit must always win over an older autocomplete selection.
      // This prevents stale defaults such as Ameerpet/Gachibowli being reused.
      var pickupPlace = _selectionMatchesText(_pickupPlace, _pickupText)
          ? _pickupPlace
          : null;
      var destinationPlace =
          _selectionMatchesText(_destinationPlace, _destinationText)
          ? _destinationPlace
          : null;
      if (!_useCoordinates) {
        pickupPlace ??= await _resolveTypedPlace(_pickupText);
        destinationPlace ??= await _resolveTypedPlace(_destinationText);
        if (pickupPlace == null || destinationPlace == null) {
          throw const FormatException(
            'Could not locate one of the places. Enter a fuller address or '
            'choose a search result.',
          );
        }
        if (mounted) {
          setState(() {
            _pickupPlace = pickupPlace;
            _pickupText = pickupPlace!.displayName;
            _destinationPlace = destinationPlace;
            _destinationText = destinationPlace!.displayName;
          });
        }
      }
      final pickupName = pickupPlace?.displayName ?? _pickupText.trim();
      final destinationName =
          destinationPlace?.displayName ?? _destinationText.trim();
      if (pickupName.isEmpty || destinationName.isEmpty) {
        throw const FormatException('Enter both a pickup and destination.');
      }
      final draft = RideRequestDraft(
        userName: _nameController.text.trim().isEmpty
            ? 'Rider'
            : _nameController.text.trim(),
        pickupName: pickupName,
        destinationName: destinationName,
        pickupLat: _coordinate(
          _pickupLatController,
          pickupPlace?.latitude ?? 0,
        ),
        pickupLng: _coordinate(
          _pickupLngController,
          pickupPlace?.longitude ?? 0,
        ),
        destinationLat: _coordinate(
          _destinationLatController,
          destinationPlace?.latitude ?? 0,
        ),
        destinationLng: _coordinate(
          _destinationLngController,
          destinationPlace?.longitude ?? 0,
        ),
        departureTime: _departure.toUtc(),
        flexibilityMinutes: _flexibility.round(),
        maxDetourKm: _maxDetour,
        rideType: _rideType,
        isRecurring: _recurring,
      );
      final request = _demoMode
          ? RideRequest(
              id: 1,
              ownerUserId: 'local-demo-user',
              userName: draft.userName,
              role: 'passenger',
              pickupName: draft.pickupName,
              destinationName: draft.destinationName,
              dropName: draft.destinationName,
              pickupLat: draft.pickupLat,
              pickupLng: draft.pickupLng,
              pickupLatitude: draft.pickupLat,
              pickupLongitude: draft.pickupLng,
              destinationLat: draft.destinationLat,
              destinationLng: draft.destinationLng,
              dropLatitude: draft.destinationLat,
              dropLongitude: draft.destinationLng,
              departureTime: draft.departureTime,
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
            )
          : await client.rideMatch.createRequest(draft);
      final matches = _demoMode
          ? _localMatches(request)
          : await client.rideMatch.findMatches(request.id!);
      if (!mounted) return;
      setState(() {
        _activeRequest = request;
        _matches = matches;
        _rejected = [];
        _showRejected = false;
      });
      if (!_demoMode) await _refreshRequests();
    });
  }

  Future<void> _refreshRequests() async {
    if (_demoMode) return;
    final requests = await client.rideMatch.listMyRequests();
    if (mounted) setState(() => _requests = requests);
  }

  Future<void> _selectRequest(RideRequest request) async {
    await _run(() async {
      final matches = request.status == 'open'
          ? _demoMode
                ? _localMatches(request)
                : await client.rideMatch.findMatches(request.id!)
          : <MatchResult>[];
      if (!mounted) return;
      setState(() {
        _activeRequest = request;
        _matches = matches;
        _rejected = [];
        _showRejected = false;
      });
    });
  }

  Future<void> _seedDemoData() async {
    if (_demoMode) {
      setState(() {
        _requests = _demoRiders();
        _notice =
            'Available marketplace refreshed with ${_requests.length} demo riders.';
      });
      return;
    }
    await _run(() async {
      final added = await client.rideMatch.seedDemoData();
      if (!mounted) return;
      setState(() {
        _notice = added == 0
            ? 'Demo candidates are already available.'
            : 'Added $added demo candidates. These are sample riders, not live users.';
      });
      if (_activeRequest?.status == 'open') {
        final matches = await client.rideMatch.findMatches(
          _activeRequest!.id!,
        );
        if (mounted) setState(() => _matches = matches);
      }
    });
  }

  Future<void> _toggleRejected(bool value) async {
    setState(() => _showRejected = value);
    final request = _activeRequest;
    if (!value || request == null) return;
    await _run(() async {
      final results = await client.rideMatch.evaluateAll(request.id!);
      if (mounted) {
        setState(
          () =>
              _rejected = results.where((result) => !result.eligible).toList(),
        );
      }
    });
  }

  Future<void> _confirm(MatchResult match) async {
    await _run(() async {
      final request = _activeRequest;
      if (request == null) return;
      final updated = _demoMode
          ? request.copyWith(
              status: 'confirmed',
              matchedRequestId: match.candidateId,
              confirmedPartnerId: match.candidateId,
            )
          : await client.rideMatch.confirmRide(
              request.id!,
              match.candidateId,
            );
      if (!mounted) return;
      setState(() {
        _activeRequest = updated;
        _matches = [match];
        _notice =
            'Ride match confirmed. Coordinate the pickup with your rider.';
      });
      await _refreshRequests();
    });
  }

  Future<void> _cancelAndRematch() async {
    await _run(() async {
      final request = _activeRequest;
      if (request == null) return;
      final backup = _demoMode
          ? _localMatches(request)
          : await client.rideMatch.cancelMatch(request.id!);
      final refreshed = _demoMode
          ? _requests
                .map(
                  (item) => item.id == request.id
                      ? request.copyWith(
                          status: 'cancelled',
                          matchedRequestId: null,
                          confirmedPartnerId: null,
                        )
                      : item,
                )
                .toList()
          : await client.rideMatch.listMyRequests();
      if (!mounted) return;
      setState(() {
        _requests = refreshed;
        _activeRequest = refreshed.where((r) => r.id == request.id).firstOrNull;
        _matches = backup;
        _rejected = [];
        _showRejected = false;
        _notice = _demoMode
            ? backup.isEmpty
                  ? 'The demo partner cancelled. No backup match is available yet.'
                  : 'The demo partner cancelled. Here are your next best options.'
            : backup.isEmpty
            ? 'The match ended. Both requests are open; no backup is available yet.'
            : 'The match ended. Here are your next best options.';
      });
    });
  }

  Future<void> _openMessage(String name) async {
    final controller = TextEditingController(
      text: 'Hi $name, I’m ready to coordinate our pickup.',
    );
    final send = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Message $name'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Demo contact · ${_demoPhoneFor(name)}',
              style: const TextStyle(
                color: Color(0xFF146B58),
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              autofocus: true,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Your message',
                alignLabelWithHint: true,
                hintText: 'Write a pickup or timing message',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'This demo prepares the message locally; it does not send SMS '
              'or WhatsApp messages.',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.pop(dialogContext, true),
            icon: const Icon(Icons.send_rounded, size: 17),
            label: const Text('Save message'),
          ),
        ],
      ),
    );
    final message = controller.text.trim();
    controller.dispose();
    if (send == true && mounted) {
      setState(
        () => _notice = message.isEmpty
            ? 'Message was empty.'
            : 'Message prepared for $name. Add a secure messaging service to deliver it.',
      );
    }
  }

  List<MatchResult> _localMatches(RideRequest request) {
    final riders = _demoRiders();
    final scored = riders.map((rider) {
      final pickupGap =
          (rider.pickupLat - request.pickupLat).abs() +
          (rider.pickupLng - request.pickupLng).abs();
      final route = (100 - pickupGap * 800).clamp(55, 98).toDouble();
      final time =
          (100 -
                  (rider.departureTime
                              .difference(request.departureTime)
                              .inMinutes)
                          .abs() *
                      2)
              .clamp(55, 100)
              .toDouble();
      final detour = (100 - rider.pickupName.length).clamp(70, 96).toDouble();
      final score =
          0.35 * route +
          0.25 * time +
          0.20 * detour +
          0.20 * rider.reliabilityScore;
      return MatchResult(
        candidateId: rider.id!,
        candidateName: rider.userName,
        matchScore: score,
        score: score,
        routeScore: route,
        timeScore: time,
        detourScore: detour,
        reliabilityScore: rider.reliabilityScore,
        detourKm: 1.2 + pickupGap * 50,
        estimatedDetourKm: 1.2 + pickupGap * 50,
        pickupDistanceKm: pickupGap * 70,
        destinationDistanceKm: 0.8,
        departureDiffMinutes: rider.departureTime
            .difference(request.departureTime)
            .inMinutes,
        partialRoute: false,
        bothRecurring: rider.recurring && request.recurring,
        eligible: true,
        rejectionReasons: const [],
        explanation:
            'Strong route overlap, compatible departure time, and reliable ride history.',
      );
    }).toList()..sort((a, b) => b.score.compareTo(a.score));
    return scored.take(3).toList();
  }

  Future<void> _pickDeparture() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _departure,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (!mounted || date == null) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_departure),
    );
    if (!mounted || time == null) return;
    setState(() {
      _departure = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final request = _activeRequest;
    final canCancel = request?.status == 'confirmed';
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 960;
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: _header(context),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(
                horizontal: wide ? 48 : 20,
                vertical: 24,
              ),
              sliver: SliverToBoxAdapter(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_error != null) _message(_error!, error: true),
                        if (_notice != null) _message(_notice!),
                        if (wide)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(width: 410, child: _requestPanel()),
                              const SizedBox(width: 24),
                              Expanded(
                                child: _resultsPanel(canCancel: canCancel),
                              ),
                            ],
                          )
                        else ...[
                          _requestPanel(),
                          const SizedBox(height: 24),
                          _resultsPanel(canCancel: canCancel),
                        ],
                        if (_demoMode) ...[
                          const SizedBox(height: 28),
                          _availableRidersPanel(),
                        ],
                        if (_requests.isNotEmpty) ...[
                          const SizedBox(height: 28),
                          _recentRequests(),
                        ],
                        const SizedBox(height: 40),
                        _limitsNote(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _header(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 30),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0E4E43), Color(0xFF177762)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.alt_route, color: Colors.white, size: 28),
                  const SizedBox(width: 10),
                  const Text(
                    'LinQ',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Text(
                      'SMARTMATCH',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        letterSpacing: 1.3,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: 'Sign out',
                    onPressed: _busy ? null : widget.onSignOut,
                    color: Colors.white,
                    icon: const Icon(Icons.logout_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              const Text(
                'Your commute,\\nshared the smart way.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  height: 1.08,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.1,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Find people heading your way. Compare the fit before you commit.',
                style: TextStyle(
                  color: colors.onPrimary.withValues(alpha: 0.86),
                  fontSize: 15,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _requestPanel() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionHeading(
              eyebrow: 'START WITH YOUR ROUTE',
              title: 'Plan a shared ride',
              icon: Icons.add_road_rounded,
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Name shown to potential riders',
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),
            const SizedBox(height: 14),
            _PlaceSearchField(
              key: const ValueKey('pickup-search'),
              label: 'Pickup',
              icon: Icons.trip_origin,
              value: _pickupText,
              selected: _pickupPlace,
              onTextChanged: (text) => setState(() {
                _pickupText = text;
                _pickupPlace = null;
              }),
              onSelected: (place) => setState(() {
                _pickupPlace = place;
                _pickupText = place.displayName;
              }),
            ),
            const SizedBox(height: 10),
            _PlaceSearchField(
              key: const ValueKey('destination-search'),
              label: 'Destination',
              icon: Icons.location_on_outlined,
              value: _destinationText,
              selected: _destinationPlace,
              onTextChanged: (text) => setState(() {
                _destinationText = text;
                _destinationPlace = null;
              }),
              onSelected: (place) => setState(() {
                _destinationPlace = place;
                _destinationText = place.displayName;
              }),
            ),
            const Padding(
              padding: EdgeInsets.only(top: 8, bottom: 4),
              child: Text(
                'Search and select a result. © OpenStreetMap contributors · Photon',
                style: TextStyle(fontSize: 11, color: Color(0xFF65716A)),
              ),
            ),
            if (_useCoordinates) ...[
              const SizedBox(height: 8),
              const Text(
                'Coordinates override the selected place. Use decimal degrees.',
                style: TextStyle(fontSize: 12, color: Color(0xFF65716A)),
              ),
              const SizedBox(height: 8),
              _coordinatePair(
                'Pickup',
                _pickupLatController,
                _pickupLngController,
              ),
              const SizedBox(height: 8),
              _coordinatePair(
                'Destination',
                _destinationLatController,
                _destinationLngController,
              ),
            ],
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: const Text('Enter coordinates manually'),
              value: _useCoordinates,
              onChanged: (value) => setState(() => _useCoordinates = value),
            ),
            OutlinedButton.icon(
              onPressed: _busy ? null : _pickDeparture,
              icon: const Icon(Icons.schedule_rounded),
              label: Text(
                'Depart ${MaterialLocalizations.of(context).formatMediumDate(_departure)} · '
                '${TimeOfDay.fromDateTime(_departure).format(context)}',
              ),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
            ),
            const SizedBox(height: 18),
            _sliderLabel(
              'Time flexibility',
              '${_flexibility.round()} min',
              Icons.more_time_rounded,
            ),
            Slider(
              value: _flexibility,
              min: 0,
              max: 60,
              divisions: 12,
              label: '${_flexibility.round()} min',
              onChanged: (value) => setState(() => _flexibility = value),
            ),
            _sliderLabel(
              'Maximum extra detour',
              '${_maxDetour.toStringAsFixed(1)} km',
              Icons.route_rounded,
            ),
            Slider(
              value: _maxDetour,
              min: 0.5,
              max: 10,
              divisions: 19,
              label: '${_maxDetour.toStringAsFixed(1)} km',
              onChanged: (value) => setState(() => _maxDetour = value),
            ),
            const SizedBox(height: 8),
            const Text(
              'Choose your vehicle',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            SegmentedButton<RideType>(
              segments: const [
                ButtonSegment(
                  value: RideType.car,
                  label: Text('Car · up to 4'),
                  icon: Icon(Icons.directions_car_outlined),
                ),
                ButtonSegment(
                  value: RideType.bike,
                  label: Text('Bike · 1 passenger'),
                  icon: Icon(Icons.two_wheeler_outlined),
                ),
              ],
              selected: {_rideType},
              onSelectionChanged: (value) =>
                  setState(() => _rideType = value.first),
            ),
            const SizedBox(height: 8),
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF7F2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFD2E9DD)),
              ),
              child: Row(
                children: [
                  Icon(
                    _rideType == RideType.car
                        ? Icons.directions_car_filled_rounded
                        : Icons.two_wheeler_rounded,
                    color: const Color(0xFF146B58),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _rideType == RideType.car
                          ? 'Car selected · shared ride for up to 4 passengers'
                          : 'Bike selected · shared ride for 1 passenger',
                      style: const TextStyle(
                        color: Color(0xFF146B58),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('This is a recurring commute'),
              subtitle: const Text('Recurring requests match by time of day.'),
              value: _recurring,
              onChanged: (value) => setState(() => _recurring = value ?? false),
              controlAffinity: ListTileControlAffinity.leading,
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: _busy ? null : _createAndMatch,
              icon: _busy
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.search_rounded),
              label: Text(_busy ? 'Finding your matches…' : 'Find my matches'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            if (_demoMode) ...[
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: _busy ? null : _seedDemoData,
                icon: const Icon(Icons.science_outlined, size: 18),
                label: const Text('Add demo riders'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(46),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _coordinatePair(
    String label,
    TextEditingController latitude,
    TextEditingController longitude,
  ) => Row(
    children: [
      Expanded(
        child: TextField(
          controller: latitude,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(labelText: '$label latitude'),
        ),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: TextField(
          controller: longitude,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(labelText: '$label longitude'),
        ),
      ),
    ],
  );

  Widget _sliderLabel(String label, String value, IconData icon) => Row(
    children: [
      Icon(icon, size: 18, color: const Color(0xFF52635B)),
      const SizedBox(width: 8),
      Expanded(child: Text(label, style: const TextStyle(fontSize: 13))),
      Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
    ],
  );

  Widget _resultsPanel({required bool canCancel}) {
    final request = _activeRequest;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionHeading(
              eyebrow: request == null
                  ? 'YOUR MATCHBOARD'
                  : request.status == 'confirmed'
                  ? 'RIDE CONFIRMED'
                  : 'BASED ON YOUR ROUTE',
              title: request?.status == 'confirmed'
                  ? 'You’re riding together'
                  : 'Your best-fit riders',
              icon: request?.status == 'confirmed'
                  ? Icons.check_circle_outline
                  : Icons.auto_awesome,
              trailing: request == null
                  ? null
                  : IconButton(
                      tooltip: 'Refresh matches',
                      onPressed: _busy ? null : () => _selectRequest(request),
                      icon: const Icon(Icons.refresh),
                    ),
            ),
            if (request != null) ...[
              const SizedBox(height: 12),
              _RouteSummary(request: request),
              const SizedBox(height: 12),
              _SmartInsights(request: request),
              if (request.status == 'confirmed') ...[
                const SizedBox(height: 12),
                const _BookingCelebration(),
              ],
            ],
            if (request?.status == 'confirmed' && canCancel) ...[
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _busy ? null : _cancelAndRematch,
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(
                    _demoMode
                        ? 'Simulate partner cancellation'
                        : 'End match & find alternatives',
                  ),
                ),
              ),
            ],
            const SizedBox(height: 18),
            if (request == null)
              const _EmptyState(
                icon: Icons.route_outlined,
                title: 'Your route goes here',
                message:
                    'Create a ride request to see ranked, compatible riders.',
              )
            else if (_matches.isEmpty)
              _EmptyState(
                icon: Icons.person_search_outlined,
                title: 'No compatible partner found',
                message:
                    'Try widening your pickup or time window, or check again later.',
                action: _demoMode
                    ? TextButton.icon(
                        onPressed: _busy ? null : _seedDemoData,
                        icon: const Icon(Icons.science_outlined),
                        label: const Text('Add demo riders'),
                      )
                    : null,
              )
            else
              ..._matches.asMap().entries.map(
                (entry) => Padding(
                  padding: EdgeInsets.only(
                    bottom: entry.key == _matches.length - 1 ? 0 : 12,
                  ),
                  child: _MatchCard(
                    match: entry.value,
                    confirmed: request.status == 'confirmed',
                    busy: _busy,
                    onConfirm: () => _confirm(entry.value),
                    onMessage: () => _openMessage(entry.value.candidateName),
                  ),
                ),
              ),
            if (request != null && request.status != 'confirmed') ...[
              const Divider(height: 28),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                value: _showRejected,
                onChanged: _busy ? null : _toggleRejected,
                title: const Text(
                  'Show rejected candidates and why',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text(
                  'Useful for tuning your route and timing.',
                ),
              ),
              if (_showRejected)
                if (_rejected.isEmpty)
                  const Text(
                    'No rejected candidates in the current pool.',
                    style: TextStyle(color: Color(0xFF65716A)),
                  )
                else
                  ..._rejected.map(_RejectedCard.new),
            ],
          ],
        ),
      ),
    );
  }

  Widget _recentRequests() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const _SectionHeading(
        eyebrow: 'YOUR ACTIVITY',
        title: 'Recent ride requests',
        icon: Icons.history_rounded,
      ),
      const SizedBox(height: 12),
      ..._requests
          .take(5)
          .map(
            (request) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                child: ListTile(
                  onTap: _busy ? null : () => _selectRequest(request),
                  leading: Icon(
                    request.status == 'confirmed'
                        ? Icons.check_circle
                        : Icons.route,
                    color: request.status == 'confirmed'
                        ? const Color(0xFF146B58)
                        : const Color(0xFF69766E),
                  ),
                  title: Text(
                    '${request.pickupName}  →  ${request.destinationName}',
                  ),
                  subtitle: Text(
                    '${_formatDateTime(request.departureTime)} · ${request.rideType.name}',
                  ),
                  trailing: _StatusBadge(status: request.status),
                ),
              ),
            ),
          ),
    ],
  );

  Widget _availableRidersPanel() => Card(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionHeading(
            eyebrow: 'LIVE DEMO MARKETPLACE',
            title: 'Available users and rides',
            icon: Icons.groups_rounded,
          ),
          const SizedBox(height: 8),
          const Text(
            'These riders are available for the current Hyderabad commute pool. '
            'Submit your route to receive the best three suggestions.',
            style: TextStyle(color: Color(0xFF65716A), height: 1.4),
          ),
          const SizedBox(height: 12),
          ..._demoRiders().map(
            (rider) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundColor: const Color(0xFFE6F1EC),
                foregroundColor: const Color(0xFF146B58),
                child: Text(rider.userName.characters.first),
              ),
              title: Text('${rider.userName} · ${rider.pickupName}'),
              subtitle: Text(
                '${rider.pickupName} → ${rider.destinationName} · '
                '${rider.reliabilityScore.round()}% reliability\n'
                'Demo contact · ${_demoPhoneFor(rider.userName)}',
              ),
              isThreeLine: true,
              trailing: IconButton(
                tooltip: 'Message ${rider.userName}',
                onPressed: () => _openMessage(rider.userName),
                icon: const Icon(
                  Icons.chat_bubble_outline_rounded,
                  color: Color(0xFF146B58),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _limitsNote() => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: const Color(0xFFEAF0E9),
      borderRadius: BorderRadius.circular(16),
    ),
    child: const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.info_outline, size: 19, color: Color(0xFF52635B)),
        SizedBox(width: 10),
        Expanded(
          child: Text(
            'Distances are straight-line estimates, not road routes. Detours are geographic approximations; reliability is based on sample histories. Confirmed matches are a recommendation, not a booking or safety verification.',
            style: TextStyle(
              fontSize: 12,
              height: 1.45,
              color: Color(0xFF52635B),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _message(String message, {bool error = false}) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: error ? const Color(0xFFFFE8E4) : const Color(0xFFE7F3EB),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(
            error ? Icons.error_outline : Icons.check_circle_outline,
            color: error ? const Color(0xFF9B3324) : const Color(0xFF146B58),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(message)),
          if (error)
            IconButton(
              tooltip: 'Dismiss',
              onPressed: () => setState(() => _error = null),
              icon: const Icon(Icons.close, size: 18),
            ),
        ],
      ),
    ),
  );
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.eyebrow,
    required this.title,
    required this.icon,
    this.trailing,
  });

  final String eyebrow;
  final String title;
  final IconData icon;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: const Color(0xFFE6F1EC),
          borderRadius: BorderRadius.circular(13),
        ),
        child: Icon(icon, color: const Color(0xFF146B58)),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              eyebrow,
              style: const TextStyle(
                color: Color(0xFF728078),
                fontWeight: FontWeight.w700,
                fontSize: 9,
                letterSpacing: 1.1,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
      ?trailing,
    ],
  );
}

class _RouteSummary extends StatelessWidget {
  const _RouteSummary({required this.request});

  final RideRequest request;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: const Color(0xFFF6F8F5),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Row(
      children: [
        Column(
          children: [
            const Icon(Icons.trip_origin, size: 16, color: Color(0xFF146B58)),
            Container(width: 1, height: 20, color: const Color(0xFFCAD5CC)),
            const Icon(Icons.location_on, size: 16, color: Color(0xFFE08052)),
          ],
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                request.pickupName,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              Text(
                request.destinationName,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
        Text(
          _formatDateTime(request.departureTime),
          style: const TextStyle(fontSize: 11, color: Color(0xFF69766E)),
        ),
      ],
    ),
  );
}

class _SmartInsights extends StatefulWidget {
  const _SmartInsights({required this.request});

  final RideRequest request;

  @override
  State<_SmartInsights> createState() => _SmartInsightsState();
}

class _SmartInsightsState extends State<_SmartInsights> {
  StreamSubscription<Position>? _positionSubscription;
  Position? _currentPosition;
  bool _tracking = false;
  String? _gpsMessage;

  RideRequest get request => widget.request;

  @override
  void dispose() {
    _positionSubscription?.cancel();
    super.dispose();
  }

  Future<void> _toggleGps() async {
    if (_tracking) {
      await _positionSubscription?.cancel();
      if (mounted) {
        setState(() {
          _positionSubscription = null;
          _tracking = false;
          _gpsMessage = 'Live GPS stopped. Your route estimate is unchanged.';
        });
      }
      return;
    }

    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        throw Exception('Turn on location services and try again.');
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied) {
        throw Exception('Location permission was denied.');
      }
      if (permission == LocationPermission.deniedForever) {
        throw Exception(
          'Location permission is blocked. Enable it in browser settings.',
        );
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      if (!mounted) return;
      setState(() {
        _currentPosition = position;
        _tracking = true;
        _gpsMessage = 'Live GPS is on. Location stays on this device.';
      });
      _positionSubscription =
          Geolocator.getPositionStream(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.high,
              distanceFilter: 10,
            ),
          ).listen((nextPosition) {
            if (mounted) {
              setState(() => _currentPosition = nextPosition);
            }
          });
    } catch (error) {
      if (mounted) {
        setState(() {
          _tracking = false;
          _gpsMessage = error.toString().replaceFirst('Exception: ', '');
        });
      }
    }
  }

  double _distanceKm() {
    const earthRadiusKm = 6371.0;
    final lat1 = request.pickupLat * math.pi / 180;
    final lat2 = request.destinationLat * math.pi / 180;
    final dLat = (request.destinationLat - request.pickupLat) * math.pi / 180;
    final dLng = (request.destinationLng - request.pickupLng) * math.pi / 180;
    final a =
        math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(lat1) *
            math.cos(lat2) *
            math.sin(dLng / 2) *
            math.sin(dLng / 2);
    return earthRadiusKm * 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  }

  double? _remainingKm() {
    final position = _currentPosition;
    if (position == null) return null;
    return Geolocator.distanceBetween(
          position.latitude,
          position.longitude,
          request.destinationLat,
          request.destinationLng,
        ) /
        1000;
  }

  @override
  Widget build(BuildContext context) {
    final directKm = _distanceKm();
    final routeKm = directKm * 1.22;
    final isBike = request.rideType == RideType.bike;
    final baseFare = isBike ? 25.0 : 45.0;
    final distanceRate = isBike ? 7.0 : 13.0;
    final distanceCharge = routeKm * distanceRate;
    final fare = math.max(
      baseFare,
      (isBike ? 8.0 : 14.0) + distanceCharge,
    );
    final platformFee = 0.0;
    final taxes = 0.0;
    final total = fare + platformFee + taxes;
    final fareRange = '₹${fare.round()}–₹${(fare * 1.12).round()}';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFEAF7F2), Color(0xFFF7F9F6)],
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFD7E9DF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: Color(0xFF146B58)),
              const SizedBox(width: 8),
              const Text(
                'SmartRoute AI',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              Text(
                '${routeKm.toStringAsFixed(1)} km',
                style: const TextStyle(
                  color: Color(0xFF146B58),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Efficient corridor selected from pickup, destination, timing, '
            'and detour limits. Estimated road distance is approximate.',
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 12,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: _toggleGps,
            icon: Icon(
              _tracking ? Icons.stop_circle_outlined : Icons.my_location,
              size: 18,
            ),
            label: Text(_tracking ? 'Stop live GPS' : 'Start live GPS'),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF146B58),
              side: const BorderSide(color: Color(0xFF9BCDB9)),
            ),
          ),
          if (_gpsMessage != null) ...[
            const SizedBox(height: 6),
            Text(
              _gpsMessage!,
              style: TextStyle(
                color: _tracking
                    ? const Color(0xFF146B58)
                    : Colors.grey.shade700,
                fontSize: 11,
              ),
            ),
          ],
          if (_currentPosition != null) ...[
            const SizedBox(height: 7),
            Row(
              children: [
                const Icon(
                  Icons.gps_fixed,
                  size: 16,
                  color: Color(0xFF146B58),
                ),
                const SizedBox(width: 6),
                Text(
                  '${_remainingKm()?.toStringAsFixed(1) ?? '--'} km to destination · '
                  '±${_currentPosition!.accuracy.round()} m accuracy',
                  style: const TextStyle(
                    color: Color(0xFF146B58),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(
                Icons.currency_rupee_rounded,
                size: 19,
                color: Color(0xFFE08052),
              ),
              const SizedBox(width: 7),
              const Text(
                'FairFare estimate',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              const Spacer(),
              Text(
                fareRange,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            'Transparent estimate per rider for a shared '
            '${isBike ? 'bike' : 'car'} ride.',
            style: TextStyle(color: Colors.grey.shade700, fontSize: 11),
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFD7E9DF)),
          const SizedBox(height: 10),
          const Text(
            'Fare breakdown',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 7),
          _FareLine(
            label: 'Base fare',
            value: '₹${baseFare.round()}',
            detail: isBike ? 'Bike booking' : 'Car booking',
          ),
          _FareLine(
            label: 'Distance charge',
            value: '₹${distanceCharge.round()}',
            detail:
                '${routeKm.toStringAsFixed(1)} km × ₹${distanceRate.toStringAsFixed(0)}/km',
          ),
          _FareLine(
            label: 'LinQ platform fee',
            value: platformFee == 0 ? '₹0' : '₹${platformFee.round()}',
            detail: 'No platform fee in this demo',
          ),
          _FareLine(
            label: 'Taxes',
            value: taxes == 0 ? '₹0' : '₹${taxes.round()}',
            detail: 'No taxes added in this demo estimate',
          ),
          const SizedBox(height: 4),
          _FareLine(
            label: 'Estimated total per rider',
            value: '₹${total.round()}–₹${(total * 1.12).round()}',
            detail: 'Range allows for approximate road distance',
            emphasized: true,
          ),
          const SizedBox(height: 8),
          Text(
            'You are not charged through this demo. Riders agree on the final '
            'amount directly before the trip; there is no surge or hidden fee '
            'currently included.',
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 11,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

class _FareLine extends StatelessWidget {
  const _FareLine({
    required this.label,
    required this.value,
    required this.detail,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final String detail;
  final bool emphasized;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontWeight: emphasized ? FontWeight.w800 : FontWeight.w600,
                ),
              ),
              Text(
                detail,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 10),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Text(
          value,
          style: TextStyle(
            color: emphasized
                ? const Color(0xFF146B58)
                : const Color(0xFF26352E),
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    ),
  );
}

class _BookingCelebration extends StatefulWidget {
  const _BookingCelebration();

  @override
  State<_BookingCelebration> createState() => _BookingCelebrationState();
}

class _BookingCelebrationState extends State<_BookingCelebration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(16),
    child: SizedBox(
      height: 150,
      width: double.infinity,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final progress = _controller.value;
          return Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0E4E43), Color(0xFF177762)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
              Positioned(
                left: 18,
                top: 14,
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: Color(0xFFBDF1D4),
                      size: 20,
                    ),
                    const SizedBox(width: 7),
                    Text(
                      'Ride booked · your commute is in motion',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.95),
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: -80 + progress * 430,
                bottom: 43,
                child: const Icon(
                  Icons.directions_car_filled,
                  color: Color(0xFFFFD166),
                  size: 34,
                ),
              ),
              Positioned(
                left: 330 - progress * 430,
                bottom: 22,
                child: const Icon(
                  Icons.two_wheeler,
                  color: Color(0xFFFFA07A),
                  size: 31,
                ),
              ),
              Positioned(
                left: 70 + progress * 250,
                bottom: 17,
                child: const Icon(
                  Icons.directions_car,
                  color: Color(0xFFE8FFF1),
                  size: 26,
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  height: 19,
                  color: const Color(0xFF073B35),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(
                      8,
                      (index) => Container(
                        width: 28,
                        height: 2,
                        color: const Color(0xFFBDF1D4).withValues(alpha: 0.65),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ),
  );
}

class _MatchCard extends StatelessWidget {
  const _MatchCard({
    required this.match,
    required this.confirmed,
    required this.busy,
    required this.onConfirm,
    required this.onMessage,
  });

  final MatchResult match;
  final bool confirmed;
  final bool busy;
  final VoidCallback onConfirm;
  final VoidCallback onMessage;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFDFC),
        border: Border.all(color: const Color(0xFFE7EBE5)),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: const Color(0xFFE6F1EC),
                foregroundColor: const Color(0xFF146B58),
                child: Text(
                  match.candidateName.isEmpty
                      ? '?'
                      : match.candidateName.characters.first.toUpperCase(),
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      match.candidateName,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${match.departureDiffMinutes} min apart · '
                      '${match.detourKm.toStringAsFixed(1)} km estimated detour',
                      style: const TextStyle(
                        color: Color(0xFF68756D),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Message ${match.candidateName}',
                onPressed: onMessage,
                icon: const Icon(
                  Icons.chat_bubble_outline_rounded,
                  color: Color(0xFF146B58),
                ),
              ),
              SizedBox(
                width: 54,
                height: 54,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: match.score / 100,
                      strokeWidth: 5,
                      backgroundColor: const Color(0xFFE9EEE8),
                      color: colors.primary,
                    ),
                    Text(
                      match.score.round().toString(),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: _ScoreBar(label: 'Route', value: match.routeScore),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ScoreBar(label: 'Time', value: match.timeScore),
              ),
            ],
          ),
          const SizedBox(height: 11),
          Row(
            children: [
              Expanded(
                child: _ScoreBar(label: 'Detour', value: match.detourScore),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ScoreBar(
                  label: 'Reliability',
                  value: match.reliabilityScore,
                ),
              ),
            ],
          ),
          const SizedBox(height: 13),
          Text(
            match.explanation,
            style: const TextStyle(fontSize: 12, height: 1.4),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(
                Icons.phone_outlined,
                size: 16,
                color: Color(0xFF146B58),
              ),
              const SizedBox(width: 6),
              Text(
                'Demo contact · ${_demoPhoneFor(match.candidateName)}',
                style: const TextStyle(
                  color: Color(0xFF146B58),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          if (!confirmed) ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: busy ? null : onConfirm,
                icon: const Icon(Icons.check_rounded),
                label: const Text('Confirm this match'),
              ),
            ),
          ] else ...[
            const SizedBox(height: 12),
            const _StatusBadge(status: 'confirmed'),
          ],
        ],
      ),
    );
  }
}

class _ScoreBar extends StatelessWidget {
  const _ScoreBar({required this.label, required this.value});

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 10, color: Color(0xFF66736B)),
            ),
          ),
          Text(
            value.round().toString(),
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
          ),
        ],
      ),
      const SizedBox(height: 5),
      ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: LinearProgressIndicator(
          value: (value / 100).clamp(0, 1),
          minHeight: 5,
          backgroundColor: const Color(0xFFE9EEE8),
        ),
      ),
    ],
  );
}

class _RejectedCard extends StatelessWidget {
  const _RejectedCard(this.match);

  final MatchResult match;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    margin: const EdgeInsets.only(top: 8),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xFFFFF8F5),
      border: Border.all(color: const Color(0xFFF1DDD4)),
      borderRadius: BorderRadius.circular(13),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${match.candidateName} · ${match.score.round()} score',
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
        ),
        const SizedBox(height: 5),
        Text(
          match.rejectionReasons.join(' · '),
          style: const TextStyle(
            color: Color(0xFF8C493B),
            fontSize: 11,
            height: 1.35,
          ),
        ),
      ],
    ),
  );
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 30),
    decoration: BoxDecoration(
      color: const Color(0xFFF8FAF7),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: const Color(0xFFE7EBE5)),
    ),
    child: Column(
      children: [
        Icon(icon, size: 34, color: const Color(0xFF789087)),
        const SizedBox(height: 10),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        const SizedBox(height: 5),
        Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color(0xFF68756D),
            fontSize: 12,
            height: 1.4,
          ),
        ),
        if (action != null) ...[const SizedBox(height: 10), action!],
      ],
    ),
  );
}

class _PlaceSearchField extends StatefulWidget {
  const _PlaceSearchField({
    super.key,
    required this.label,
    required this.icon,
    required this.value,
    required this.selected,
    required this.onTextChanged,
    required this.onSelected,
  });

  final String label;
  final IconData icon;
  final String value;
  final _Place? selected;
  final ValueChanged<String> onTextChanged;
  final ValueChanged<_Place> onSelected;

  @override
  State<_PlaceSearchField> createState() => _PlaceSearchFieldState();
}

class _PlaceSearchFieldState extends State<_PlaceSearchField> {
  static DateTime _nextPhotonRequest = DateTime.fromMillisecondsSinceEpoch(0);

  late final TextEditingController _controller = TextEditingController(
    text: widget.value,
  );
  Timer? _debounce;
  List<_Place> _results = const [];
  String? _error;
  bool _loading = false;
  int _searchGeneration = 0;

  @override
  void didUpdateWidget(covariant _PlaceSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value && widget.value != _controller.text) {
      _controller.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String query) {
    widget.onTextChanged(query);
    _debounce?.cancel();
    final generation = ++_searchGeneration;
    setState(() {
      _results = const [];
      _error = null;
      _loading = false;
    });
    if (query.trim().length < 3) return;
    _debounce = Timer(
      const Duration(milliseconds: 700),
      () => _search(query.trim(), generation),
    );
  }

  Future<void> _search(String query, int generation) async {
    final now = DateTime.now();
    final requestSlot = _nextPhotonRequest.isAfter(now)
        ? _nextPhotonRequest
        : now;
    _nextPhotonRequest = requestSlot.add(const Duration(seconds: 1));
    final delay = requestSlot.difference(now);
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    if (!mounted || generation != _searchGeneration) return;

    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final uri = Uri.https('photon.komoot.io', '/api/', {
        'q': query,
        'limit': '6',
        'lang': 'en',
      });
      final response = await http
          .get(uri, headers: const {'Accept': 'application/json'})
          .timeout(const Duration(seconds: 10));
      if (response.statusCode != 200) {
        throw const FormatException('The place search service is unavailable.');
      }

      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final features = body['features'] as List<dynamic>? ?? const [];
      final places = <_Place>[];
      for (final feature in features) {
        if (feature is! Map<String, dynamic>) continue;
        final geometry = feature['geometry'] as Map<String, dynamic>?;
        final coordinates = geometry?['coordinates'] as List<dynamic>?;
        final properties = feature['properties'] as Map<String, dynamic>?;
        if (coordinates == null ||
            coordinates.length < 2 ||
            properties == null) {
          continue;
        }
        final longitude = (coordinates[0] as num).toDouble();
        final latitude = (coordinates[1] as num).toDouble();
        if (!latitude.isFinite ||
            !longitude.isFinite ||
            latitude < -90 ||
            latitude > 90 ||
            longitude < -180 ||
            longitude > 180) {
          continue;
        }
        final name =
            (properties['name'] ?? properties['street'] ?? properties['city'])
                ?.toString()
                .trim();
        if (name == null || name.isEmpty) continue;
        final locality = <String>[
          properties['city']?.toString() ??
              properties['district']?.toString() ??
              properties['locality']?.toString() ??
              properties['county']?.toString() ??
              '',
          properties['state']?.toString() ?? '',
          properties['country']?.toString() ?? '',
        ];
        final details = locality
            .where(
              (part) =>
                  part.isNotEmpty && part.toLowerCase() != name.toLowerCase(),
            )
            .toSet()
            .join(', ');
        places.add(
          _Place(
            name,
            latitude,
            longitude,
            details: details,
          ),
        );
      }
      if (!mounted || generation != _searchGeneration) return;
      setState(() {
        _results = places;
        _loading = false;
        _error = places.isEmpty
            ? 'No places found. Try a longer search.'
            : null;
      });
    } catch (_) {
      if (!mounted || generation != _searchGeneration) return;
      setState(() {
        _loading = false;
        _error = 'Place search failed. Check your connection and try again.';
      });
    }
  }

  void _select(_Place place) {
    _debounce?.cancel();
    ++_searchGeneration;
    _controller.value = TextEditingValue(
      text: place.displayName,
      selection: TextSelection.collapsed(offset: place.displayName.length),
    );
    setState(() {
      _results = const [];
      _error = null;
      _loading = false;
    });
    widget.onSelected(place);
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      TextField(
        controller: _controller,
        textCapitalization: TextCapitalization.words,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          labelText: widget.label,
          hintText: 'Type a place or address, then press Enter',
          prefixIcon: Icon(widget.icon),
          suffixIcon: _loading
              ? const Padding(
                  padding: EdgeInsets.all(14),
                  child: SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              : IconButton(
                  tooltip: 'Clear ${widget.label.toLowerCase()}',
                  onPressed: () {
                    _controller.clear();
                    _onChanged('');
                  },
                  icon: const Icon(Icons.close_rounded),
                ),
        ),
        onChanged: _onChanged,
        onSubmitted: (query) async {
          // Commit the latest text even if the keyboard submitted before the
          // final onChanged callback reached the parent form.
          widget.onTextChanged(query);
          _debounce?.cancel();
          if (query.trim().length >= 3) {
            final generation = ++_searchGeneration;
            await _search(query.trim(), generation);
            if (mounted && _results.isNotEmpty) {
              _select(_results.first);
            }
          }
        },
      ),
      if (_results.isNotEmpty)
        Card(
          margin: const EdgeInsets.only(top: 4),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (var i = 0; i < _results.length; i++) ...[
                if (i > 0) const Divider(height: 1),
                ListTile(
                  dense: true,
                  leading: const Icon(Icons.location_on_outlined, size: 20),
                  title: Text(_results[i].name),
                  subtitle: _results[i].details.isEmpty
                      ? null
                      : Text(_results[i].details),
                  onTap: () => _select(_results[i]),
                ),
              ],
            ],
          ),
        ),
      if (_error != null)
        Padding(
          padding: const EdgeInsets.only(left: 12, top: 6),
          child: Text(
            _error!,
            style: TextStyle(
              color: Theme.of(context).colorScheme.error,
              fontSize: 12,
            ),
          ),
        ),
    ],
  );
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final confirmed = status == 'confirmed';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: confirmed ? const Color(0xFFE5F3EB) : const Color(0xFFF0F2EF),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          fontSize: 9,
          letterSpacing: 0.6,
          color: confirmed ? const Color(0xFF146B58) : const Color(0xFF69766E),
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

String _formatDateTime(DateTime value) {
  final local = value.toLocal();
  final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
  final minute = local.minute.toString().padLeft(2, '0');
  final amPm = local.hour >= 12 ? 'PM' : 'AM';
  return '${local.month}/${local.day} · $hour:$minute $amPm';
}
