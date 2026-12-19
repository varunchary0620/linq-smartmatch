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
import 'package:serverpod/serverpod.dart' as _is;

/// A ride request submitted by a driver or passenger.
abstract class RideRequest
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideRequest._({
    this.id,
    required this.userName,
    required this.role,
    required this.pickupName,
    required this.dropName,
    required this.pickupLatitude,
    required this.pickupLongitude,
    required this.dropLatitude,
    required this.dropLongitude,
    required this.departureTime,
    required this.flexibilityMinutes,
    required this.maxDetourKm,
    required this.rideType,
    required this.recurring,
    required this.reliabilityScore,
    required this.status,
    required this.createdAt,
  });

  factory RideRequest({
    int? id,
    required String userName,
    required String role,
    required String pickupName,
    required String dropName,
    required double pickupLatitude,
    required double pickupLongitude,
    required double dropLatitude,
    required double dropLongitude,
    required DateTime departureTime,
    required int flexibilityMinutes,
    required double maxDetourKm,
    required String rideType,
    required bool recurring,
    required double reliabilityScore,
    required String status,
    required DateTime createdAt,
  }) = _RideRequestImpl;

  factory RideRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideRequest(
      id: jsonSerialization['id'] as int?,
      userName: jsonSerialization['userName'] as String,
      role: jsonSerialization['role'] as String,
      pickupName: jsonSerialization['pickupName'] as String,
      dropName: jsonSerialization['dropName'] as String,
      pickupLatitude: (jsonSerialization['pickupLatitude'] as num).toDouble(),
      pickupLongitude: (jsonSerialization['pickupLongitude'] as num).toDouble(),
      dropLatitude: (jsonSerialization['dropLatitude'] as num).toDouble(),
      dropLongitude: (jsonSerialization['dropLongitude'] as num).toDouble(),
      departureTime: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['departureTime'],
      ),
      flexibilityMinutes: jsonSerialization['flexibilityMinutes'] as int,
      maxDetourKm: (jsonSerialization['maxDetourKm'] as num).toDouble(),
      rideType: jsonSerialization['rideType'] as String,
      recurring: _is.BoolJsonExtension.fromJson(jsonSerialization['recurring']),
      reliabilityScore: (jsonSerialization['reliabilityScore'] as num)
          .toDouble(),
      status: jsonSerialization['status'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = RideRequestTable();

  static const db = RideRequestRepository._();

  @override
  int? id;

  /// Display name of the user who submitted the request.
  String userName;

  /// "driver" or "passenger".
  String role;

  /// Human-readable pickup label.
  String pickupName;

  /// Human-readable drop label.
  String dropName;

  /// Pickup latitude in degrees.
  double pickupLatitude;

  /// Pickup longitude in degrees.
  double pickupLongitude;

  /// Drop latitude in degrees.
  double dropLatitude;

  /// Drop longitude in degrees.
  double dropLongitude;

  /// Desired departure time (UTC).
  DateTime departureTime;

  /// Flexibility around departure time, in minutes.
  int flexibilityMinutes;

  /// Maximum acceptable detour, in kilometers.
  double maxDetourKm;

  /// "car" or "bike".
  String rideType;

  /// Whether this is a recurring commute.
  bool recurring;

  /// Reliability score 0-100. Server-set only; never trusted from client.
  double reliabilityScore;

  /// "available" | "confirmed" | "cancelled".
  String status;

  /// Server-set creation timestamp (UTC).
  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideRequest copyWith({
    int? id,
    String? userName,
    String? role,
    String? pickupName,
    String? dropName,
    double? pickupLatitude,
    double? pickupLongitude,
    double? dropLatitude,
    double? dropLongitude,
    DateTime? departureTime,
    int? flexibilityMinutes,
    double? maxDetourKm,
    String? rideType,
    bool? recurring,
    double? reliabilityScore,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideRequest',
      if (id != null) 'id': id,
      'userName': userName,
      'role': role,
      'pickupName': pickupName,
      'dropName': dropName,
      'pickupLatitude': pickupLatitude,
      'pickupLongitude': pickupLongitude,
      'dropLatitude': dropLatitude,
      'dropLongitude': dropLongitude,
      'departureTime': departureTime.toJson(),
      'flexibilityMinutes': flexibilityMinutes,
      'maxDetourKm': maxDetourKm,
      'rideType': rideType,
      'recurring': recurring,
      'reliabilityScore': reliabilityScore,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideRequest',
      if (id != null) 'id': id,
      'userName': userName,
      'role': role,
      'pickupName': pickupName,
      'dropName': dropName,
      'pickupLatitude': pickupLatitude,
      'pickupLongitude': pickupLongitude,
      'dropLatitude': dropLatitude,
      'dropLongitude': dropLongitude,
      'departureTime': departureTime.toJson(),
      'flexibilityMinutes': flexibilityMinutes,
      'maxDetourKm': maxDetourKm,
      'rideType': rideType,
      'recurring': recurring,
      'reliabilityScore': reliabilityScore,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  static RideRequestInclude include() {
    return RideRequestInclude._();
  }

  static RideRequestIncludeList includeList({
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    RideRequestInclude? include,
  }) {
    return RideRequestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideRequestImpl extends RideRequest {
  _RideRequestImpl({
    int? id,
    required String userName,
    required String role,
    required String pickupName,
    required String dropName,
    required double pickupLatitude,
    required double pickupLongitude,
    required double dropLatitude,
    required double dropLongitude,
    required DateTime departureTime,
    required int flexibilityMinutes,
    required double maxDetourKm,
    required String rideType,
    required bool recurring,
    required double reliabilityScore,
    required String status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userName: userName,
         role: role,
         pickupName: pickupName,
         dropName: dropName,
         pickupLatitude: pickupLatitude,
         pickupLongitude: pickupLongitude,
         dropLatitude: dropLatitude,
         dropLongitude: dropLongitude,
         departureTime: departureTime,
         flexibilityMinutes: flexibilityMinutes,
         maxDetourKm: maxDetourKm,
         rideType: rideType,
         recurring: recurring,
         reliabilityScore: reliabilityScore,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideRequest copyWith({
    Object? id = _Undefined,
    String? userName,
    String? role,
    String? pickupName,
    String? dropName,
    double? pickupLatitude,
    double? pickupLongitude,
    double? dropLatitude,
    double? dropLongitude,
    DateTime? departureTime,
    int? flexibilityMinutes,
    double? maxDetourKm,
    String? rideType,
    bool? recurring,
    double? reliabilityScore,
    String? status,
    DateTime? createdAt,
  }) {
    return RideRequest(
      id: id is int? ? id : this.id,
      userName: userName ?? this.userName,
      role: role ?? this.role,
      pickupName: pickupName ?? this.pickupName,
      dropName: dropName ?? this.dropName,
      pickupLatitude: pickupLatitude ?? this.pickupLatitude,
      pickupLongitude: pickupLongitude ?? this.pickupLongitude,
      dropLatitude: dropLatitude ?? this.dropLatitude,
      dropLongitude: dropLongitude ?? this.dropLongitude,
      departureTime: departureTime ?? this.departureTime,
      flexibilityMinutes: flexibilityMinutes ?? this.flexibilityMinutes,
      maxDetourKm: maxDetourKm ?? this.maxDetourKm,
      rideType: rideType ?? this.rideType,
      recurring: recurring ?? this.recurring,
      reliabilityScore: reliabilityScore ?? this.reliabilityScore,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RideRequestUpdateTable extends _is.UpdateTable<RideRequestTable> {
  RideRequestUpdateTable(super.table);

  _is.ColumnValue<String, String> userName(String value) => _is.ColumnValue(
    table.userName,
    value,
  );

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<String, String> pickupName(String value) => _is.ColumnValue(
    table.pickupName,
    value,
  );

  _is.ColumnValue<String, String> dropName(String value) => _is.ColumnValue(
    table.dropName,
    value,
  );

  _is.ColumnValue<double, double> pickupLatitude(double value) =>
      _is.ColumnValue(
        table.pickupLatitude,
        value,
      );

  _is.ColumnValue<double, double> pickupLongitude(double value) =>
      _is.ColumnValue(
        table.pickupLongitude,
        value,
      );

  _is.ColumnValue<double, double> dropLatitude(double value) => _is.ColumnValue(
    table.dropLatitude,
    value,
  );

  _is.ColumnValue<double, double> dropLongitude(double value) =>
      _is.ColumnValue(
        table.dropLongitude,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> departureTime(DateTime value) =>
      _is.ColumnValue(
        table.departureTime,
        value,
      );

  _is.ColumnValue<int, int> flexibilityMinutes(int value) => _is.ColumnValue(
    table.flexibilityMinutes,
    value,
  );

  _is.ColumnValue<double, double> maxDetourKm(double value) => _is.ColumnValue(
    table.maxDetourKm,
    value,
  );

  _is.ColumnValue<String, String> rideType(String value) => _is.ColumnValue(
    table.rideType,
    value,
  );

  _is.ColumnValue<bool, bool> recurring(bool value) => _is.ColumnValue(
    table.recurring,
    value,
  );

  _is.ColumnValue<double, double> reliabilityScore(double value) =>
      _is.ColumnValue(
        table.reliabilityScore,
        value,
      );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RideRequestTable extends _is.Table<int?> {
  RideRequestTable({super.tableRelation}) : super(tableName: 'ride_request') {
    updateTable = RideRequestUpdateTable(this);
    userName = _is.ColumnString(
      'userName',
      this,
    );
    role = _is.ColumnString(
      'role',
      this,
    );
    pickupName = _is.ColumnString(
      'pickupName',
      this,
    );
    dropName = _is.ColumnString(
      'dropName',
      this,
    );
    pickupLatitude = _is.ColumnDouble(
      'pickupLatitude',
      this,
    );
    pickupLongitude = _is.ColumnDouble(
      'pickupLongitude',
      this,
    );
    dropLatitude = _is.ColumnDouble(
      'dropLatitude',
      this,
    );
    dropLongitude = _is.ColumnDouble(
      'dropLongitude',
      this,
    );
    departureTime = _is.ColumnDateTime(
      'departureTime',
      this,
    );
    flexibilityMinutes = _is.ColumnInt(
      'flexibilityMinutes',
      this,
    );
    maxDetourKm = _is.ColumnDouble(
      'maxDetourKm',
      this,
    );
    rideType = _is.ColumnString(
      'rideType',
      this,
    );
    recurring = _is.ColumnBool(
      'recurring',
      this,
    );
    reliabilityScore = _is.ColumnDouble(
      'reliabilityScore',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final RideRequestUpdateTable updateTable;

  /// Display name of the user who submitted the request.
  late final _is.ColumnString userName;

  /// "driver" or "passenger".
  late final _is.ColumnString role;

  /// Human-readable pickup label.
  late final _is.ColumnString pickupName;

  /// Human-readable drop label.
  late final _is.ColumnString dropName;

  /// Pickup latitude in degrees.
  late final _is.ColumnDouble pickupLatitude;

  /// Pickup longitude in degrees.
  late final _is.ColumnDouble pickupLongitude;

  /// Drop latitude in degrees.
  late final _is.ColumnDouble dropLatitude;

  /// Drop longitude in degrees.
  late final _is.ColumnDouble dropLongitude;

  /// Desired departure time (UTC).
  late final _is.ColumnDateTime departureTime;

  /// Flexibility around departure time, in minutes.
  late final _is.ColumnInt flexibilityMinutes;

  /// Maximum acceptable detour, in kilometers.
  late final _is.ColumnDouble maxDetourKm;

  /// "car" or "bike".
  late final _is.ColumnString rideType;

  /// Whether this is a recurring commute.
  late final _is.ColumnBool recurring;

  /// Reliability score 0-100. Server-set only; never trusted from client.
  late final _is.ColumnDouble reliabilityScore;

  /// "available" | "confirmed" | "cancelled".
  late final _is.ColumnString status;

  /// Server-set creation timestamp (UTC).
  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userName,
    role,
    pickupName,
    dropName,
    pickupLatitude,
    pickupLongitude,
    dropLatitude,
    dropLongitude,
    departureTime,
    flexibilityMinutes,
    maxDetourKm,
    rideType,
    recurring,
    reliabilityScore,
    status,
    createdAt,
  ];
}

class RideRequestInclude extends _is.IncludeObject {
  RideRequestInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideRequest.t;
}

class RideRequestIncludeList extends _is.IncludeList {
  RideRequestIncludeList._({
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideRequest.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideRequest.t;
}

class RideRequestRepository {
  const RideRequestRepository._();

  /// Returns a list of [RideRequest]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<RideRequest>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideRequest>(
      where: where?.call(RideRequest.t),
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideRequest]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `RideRequest.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<RideRequest>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideRequest>(
      where: where?.call(RideRequest.t),
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideRequest] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<RideRequest?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    int? offset,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideRequest>(
      where: where?.call(RideRequest.t),
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideRequest] by its [id] or null if no such row exists.
  Future<RideRequest?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideRequest>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideRequest]s in the list and returns the inserted rows.
  ///
  /// The returned [RideRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRequest>> insert(
    _is.DatabaseSession session,
    List<RideRequest> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideRequest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideRequest] and returns the inserted row.
  ///
  /// The returned [RideRequest] will have its `id` field set.
  Future<RideRequest> insertRow(
    _is.DatabaseSession session,
    RideRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideRequest]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [RideRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRequest>> upsert(
    _is.DatabaseSession session,
    List<RideRequest> rows, {
    required _is.ColumnSelections<RideRequestTable> conflictColumns,
    _is.ColumnSelections<RideRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<RideRequestTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideRequest>(
      rows,
      conflictColumns: conflictColumns(RideRequest.t),
      updateColumns: updateColumns?.call(RideRequest.t),
      updateWhere: updateWhere?.call(RideRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideRequest] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [RideRequest] will have its `id` field set.
  Future<RideRequest?> upsertRow(
    _is.DatabaseSession session,
    RideRequest row, {
    required _is.ColumnSelections<RideRequestTable> conflictColumns,
    _is.ColumnSelections<RideRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<RideRequestTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideRequest>(
      row,
      conflictColumns: conflictColumns(RideRequest.t),
      updateColumns: updateColumns?.call(RideRequest.t),
      updateWhere: updateWhere?.call(RideRequest.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideRequest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRequest>> update(
    _is.DatabaseSession session,
    List<RideRequest> rows, {
    _is.ColumnSelections<RideRequestTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideRequest>(
      rows,
      columns: columns?.call(RideRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideRequest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideRequest> updateRow(
    _is.DatabaseSession session,
    RideRequest row, {
    _is.ColumnSelections<RideRequestTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideRequest>(
      row,
      columns: columns?.call(RideRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideRequest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideRequest?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideRequestUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideRequest>(
      id,
      columnValues: columnValues(RideRequest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideRequest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRequest>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideRequestUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideRequestTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideRequest>(
      columnValues: columnValues(RideRequest.t.updateTable),
      where: where(RideRequest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideRequest]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRequest>> delete(
    _is.DatabaseSession session,
    List<RideRequest> rows, {
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideRequest>(
      rows,
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideRequest].
  Future<RideRequest> deleteRow(
    _is.DatabaseSession session,
    RideRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRequest>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideRequestTable> where,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideRequest>(
      where: where(RideRequest.t),
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideRequest>(
      where: where?.call(RideRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideRequest] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideRequestTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideRequest>(
      where: where(RideRequest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
