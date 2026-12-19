/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:gotogether_rides_client/src/protocol/match_result.dart'
    as _i2eavyc4;
import 'package:gotogether_rides_client/src/protocol/ride_request.dart'
    as _iyc4erek;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'match_result.dart' as _iai9feud;
import 'ride_cancel_result.dart' as _ivg1qqy2;
import 'ride_confirm_result.dart' as _iizr2zqo;
import 'ride_confirmation.dart' as _ijc4rpl7;
import 'ride_exception.dart' as _ioxwsgjh;
import 'ride_request.dart' as _i5hausiq;
export 'greetings/greeting.dart';
export 'match_result.dart';
export 'ride_cancel_result.dart';
export 'ride_confirm_result.dart';
export 'ride_confirmation.dart';
export 'ride_exception.dart';
export 'ride_request.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_iai9feud.MatchResult>,
          _isc.getType<_ivg1qqy2.RideCancelResult>,
          _isc.getType<_iizr2zqo.RideConfirmResult>,
          _isc.getType<_ijc4rpl7.RideConfirmation>,
          _isc.getType<_ioxwsgjh.RideException>,
          _isc.getType<_i5hausiq.RideRequest>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_iai9feud.MatchResult?>,
          _isc.getType<_ivg1qqy2.RideCancelResult?>,
          _isc.getType<_iizr2zqo.RideConfirmResult?>,
          _isc.getType<_ijc4rpl7.RideConfirmation?>,
          _isc.getType<_ioxwsgjh.RideException?>,
          _isc.getType<_i5hausiq.RideRequest?>,
          _isc.getType<List<_iai9feud.MatchResult>>,
          _isc.getType<List<_iyc4erek.RideRequest>>,
          _isc.getType<List<_i2eavyc4.MatchResult>>,
        ],
        modules: const [],
        classNames: const [
          'Greeting',
          'MatchResult',
          'RideCancelResult',
          'RideConfirmResult',
          'RideConfirmation',
          'RideException',
          'RideRequest',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _iai9feud.MatchResult) {
      return _iai9feud.MatchResult.fromJson(data) as T;
    }
    if (t == _ivg1qqy2.RideCancelResult) {
      return _ivg1qqy2.RideCancelResult.fromJson(data) as T;
    }
    if (t == _iizr2zqo.RideConfirmResult) {
      return _iizr2zqo.RideConfirmResult.fromJson(data) as T;
    }
    if (t == _ijc4rpl7.RideConfirmation) {
      return _ijc4rpl7.RideConfirmation.fromJson(data) as T;
    }
    if (t == _ioxwsgjh.RideException) {
      return _ioxwsgjh.RideException.fromJson(data) as T;
    }
    if (t == _i5hausiq.RideRequest) {
      return _i5hausiq.RideRequest.fromJson(data) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iai9feud.MatchResult?>()) {
      return (data != null ? _iai9feud.MatchResult.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivg1qqy2.RideCancelResult?>()) {
      return (data != null ? _ivg1qqy2.RideCancelResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iizr2zqo.RideConfirmResult?>()) {
      return (data != null ? _iizr2zqo.RideConfirmResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ijc4rpl7.RideConfirmation?>()) {
      return (data != null ? _ijc4rpl7.RideConfirmation.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ioxwsgjh.RideException?>()) {
      return (data != null ? _ioxwsgjh.RideException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i5hausiq.RideRequest?>()) {
      return (data != null ? _i5hausiq.RideRequest.fromJson(data) : null) as T;
    }
    if (t == List<_iai9feud.MatchResult>) {
      return (data as List)
              .map((e) => deserialize<_iai9feud.MatchResult>(e))
              .toList()
          as T;
    }
    if (t == List<_iyc4erek.RideRequest>) {
      return (data as List)
              .map((e) => deserialize<_iyc4erek.RideRequest>(e))
              .toList()
          as T;
    }
    if (t == List<_i2eavyc4.MatchResult>) {
      return (data as List)
              .map((e) => deserialize<_i2eavyc4.MatchResult>(e))
              .toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _iai9feud.MatchResult => 'MatchResult',
      _ivg1qqy2.RideCancelResult => 'RideCancelResult',
      _iizr2zqo.RideConfirmResult => 'RideConfirmResult',
      _ijc4rpl7.RideConfirmation => 'RideConfirmation',
      _ioxwsgjh.RideException => 'RideException',
      _i5hausiq.RideRequest => 'RideRequest',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'gotogether_rides.',
        '',
      );
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iai9feud.MatchResult():
        return 'MatchResult';
      case _ivg1qqy2.RideCancelResult():
        return 'RideCancelResult';
      case _iizr2zqo.RideConfirmResult():
        return 'RideConfirmResult';
      case _ijc4rpl7.RideConfirmation():
        return 'RideConfirmation';
      case _ioxwsgjh.RideException():
        return 'RideException';
      case _i5hausiq.RideRequest():
        return 'RideRequest';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'MatchResult') {
      return deserialize<_iai9feud.MatchResult>(data['data']);
    }
    if (dataClassName == 'RideCancelResult') {
      return deserialize<_ivg1qqy2.RideCancelResult>(data['data']);
    }
    if (dataClassName == 'RideConfirmResult') {
      return deserialize<_iizr2zqo.RideConfirmResult>(data['data']);
    }
    if (dataClassName == 'RideConfirmation') {
      return deserialize<_ijc4rpl7.RideConfirmation>(data['data']);
    }
    if (dataClassName == 'RideException') {
      return deserialize<_ioxwsgjh.RideException>(data['data']);
    }
    if (dataClassName == 'RideRequest') {
      return deserialize<_i5hausiq.RideRequest>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'gotogether_rides';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
