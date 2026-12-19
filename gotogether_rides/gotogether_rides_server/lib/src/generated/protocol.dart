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
import 'package:gotogether_rides_server/src/generated/match_result.dart'
    as _iu1b5d7a;
import 'package:gotogether_rides_server/src/generated/ride_request.dart'
    as _iv9oop03;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_iai9feud.MatchResult>,
          _is.getType<_ivg1qqy2.RideCancelResult>,
          _is.getType<_iizr2zqo.RideConfirmResult>,
          _is.getType<_ijc4rpl7.RideConfirmation>,
          _is.getType<_ioxwsgjh.RideException>,
          _is.getType<_i5hausiq.RideRequest>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_iai9feud.MatchResult?>,
          _is.getType<_ivg1qqy2.RideCancelResult?>,
          _is.getType<_iizr2zqo.RideConfirmResult?>,
          _is.getType<_ijc4rpl7.RideConfirmation?>,
          _is.getType<_ioxwsgjh.RideException?>,
          _is.getType<_i5hausiq.RideRequest?>,
          _is.getType<List<_iai9feud.MatchResult>>,
          _is.getType<List<_iv9oop03.RideRequest>>,
          _is.getType<List<_iu1b5d7a.MatchResult>>,
        ],
        modules: const [_isp.Protocol.new],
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'ride_confirmation',
      dartName: 'RideConfirmation',
      schema: 'public',
      module: 'gotogether_rides',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'passengerRequestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'driverRequestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'confirmedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'cancelledAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'cancelledByRequestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_confirmation_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_confirmation_passenger_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'passengerRequestId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_confirmation_driver_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'driverRequestId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_request',
      dartName: 'RideRequest',
      schema: 'public',
      module: 'gotogether_rides',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pickupName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'dropName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLatitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'pickupLongitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'dropLatitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'dropLongitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'departureTime',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'flexibilityMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'maxDetourKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'rideType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recurring',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'reliabilityScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_request_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_request_departure_time_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'departureTime',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_request_ride_type_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rideType',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iai9feud.MatchResult?>()) {
      return (data != null ? _iai9feud.MatchResult.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ivg1qqy2.RideCancelResult?>()) {
      return (data != null ? _ivg1qqy2.RideCancelResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iizr2zqo.RideConfirmResult?>()) {
      return (data != null ? _iizr2zqo.RideConfirmResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ijc4rpl7.RideConfirmation?>()) {
      return (data != null ? _ijc4rpl7.RideConfirmation.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ioxwsgjh.RideException?>()) {
      return (data != null ? _ioxwsgjh.RideException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i5hausiq.RideRequest?>()) {
      return (data != null ? _i5hausiq.RideRequest.fromJson(data) : null) as T;
    }
    if (t == List<_iai9feud.MatchResult>) {
      return (data as List)
              .map((e) => deserialize<_iai9feud.MatchResult>(e))
              .toList()
          as T;
    }
    if (t == List<_iv9oop03.RideRequest>) {
      return (data as List)
              .map((e) => deserialize<_iv9oop03.RideRequest>(e))
              .toList()
          as T;
    }
    if (t == List<_iu1b5d7a.MatchResult>) {
      return (data as List)
              .map((e) => deserialize<_iu1b5d7a.MatchResult>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ijc4rpl7.RideConfirmation:
        return _ijc4rpl7.RideConfirmation.t;
      case _i5hausiq.RideRequest:
        return _i5hausiq.RideRequest.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
