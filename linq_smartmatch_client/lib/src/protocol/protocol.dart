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
import 'package:linq_smartmatch_client/src/protocol/ride_matching/match_result.dart'
    as _iszfdnlf;
import 'package:linq_smartmatch_client/src/protocol/ride_matching/ride_request.dart'
    as _is9l2273;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'ride_matching/match_result.dart' as _ikytjxf1;
import 'ride_matching/ride_request.dart' as _i4auib36;
import 'ride_matching/ride_request_draft.dart' as _igjcs9da;
import 'ride_matching/ride_type.dart' as _ijn9tlfz;
export 'greetings/greeting.dart';
export 'ride_matching/match_result.dart';
export 'ride_matching/ride_request.dart';
export 'ride_matching/ride_request_draft.dart';
export 'ride_matching/ride_type.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ikytjxf1.MatchResult>,
          _isc.getType<_i4auib36.RideRequest>,
          _isc.getType<_igjcs9da.RideRequestDraft>,
          _isc.getType<_ijn9tlfz.RideType>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ikytjxf1.MatchResult?>,
          _isc.getType<_i4auib36.RideRequest?>,
          _isc.getType<_igjcs9da.RideRequestDraft?>,
          _isc.getType<_ijn9tlfz.RideType?>,
          _isc.getType<List<String>>,
          _isc.getType<List<int>>,
          _isc.getType<List<int>?>,
          _isc.getType<List<_is9l2273.RideRequest>>,
          _isc.getType<List<_iszfdnlf.MatchResult>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'MatchResult',
          'RideRequest',
          'RideRequestDraft',
          'RideType',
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
    if (t == _ikytjxf1.MatchResult) {
      return _ikytjxf1.MatchResult.fromJson(data) as T;
    }
    if (t == _i4auib36.RideRequest) {
      return _i4auib36.RideRequest.fromJson(data) as T;
    }
    if (t == _igjcs9da.RideRequestDraft) {
      return _igjcs9da.RideRequestDraft.fromJson(data) as T;
    }
    if (t == _ijn9tlfz.RideType) {
      return _ijn9tlfz.RideType.fromJson(data) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikytjxf1.MatchResult?>()) {
      return (data != null ? _ikytjxf1.MatchResult.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i4auib36.RideRequest?>()) {
      return (data != null ? _i4auib36.RideRequest.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_igjcs9da.RideRequestDraft?>()) {
      return (data != null ? _igjcs9da.RideRequestDraft.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ijn9tlfz.RideType?>()) {
      return (data != null ? _ijn9tlfz.RideType.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == _isc.getType<List<int>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<int>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_is9l2273.RideRequest>) {
      return (data as List)
              .map((e) => deserialize<_is9l2273.RideRequest>(e))
              .toList()
          as T;
    }
    if (t == List<_iszfdnlf.MatchResult>) {
      return (data as List)
              .map((e) => deserialize<_iszfdnlf.MatchResult>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _ikytjxf1.MatchResult => 'MatchResult',
      _i4auib36.RideRequest => 'RideRequest',
      _igjcs9da.RideRequestDraft => 'RideRequestDraft',
      _ijn9tlfz.RideType => 'RideType',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'linq_smartmatch.',
        '',
      );
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ikytjxf1.MatchResult():
        return 'MatchResult';
      case _i4auib36.RideRequest():
        return 'RideRequest';
      case _igjcs9da.RideRequestDraft():
        return 'RideRequestDraft';
      case _ijn9tlfz.RideType():
        return 'RideType';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
      return deserialize<_ikytjxf1.MatchResult>(data['data']);
    }
    if (dataClassName == 'RideRequest') {
      return deserialize<_i4auib36.RideRequest>(data['data']);
    }
    if (dataClassName == 'RideRequestDraft') {
      return deserialize<_igjcs9da.RideRequestDraft>(data['data']);
    }
    if (dataClassName == 'RideType') {
      return deserialize<_ijn9tlfz.RideType>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('linq_smartmatch', this);
    _iacc.Protocol().registerHostProtocol('linq_smartmatch', this);
  }

  @override
  String getModuleName() => 'linq_smartmatch';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
