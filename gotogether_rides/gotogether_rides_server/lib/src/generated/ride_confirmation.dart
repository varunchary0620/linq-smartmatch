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

/// Confirmation record for a matched passenger/driver pair.
/// Kept separate so cancelRide can take a confirmed ride ID cleanly.
abstract class RideConfirmation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideConfirmation._({
    this.id,
    required this.passengerRequestId,
    required this.driverRequestId,
    required this.status,
    required this.confirmedAt,
    this.cancelledAt,
    this.cancelledByRequestId,
  });

  factory RideConfirmation({
    int? id,
    required int passengerRequestId,
    required int driverRequestId,
    required String status,
    required DateTime confirmedAt,
    DateTime? cancelledAt,
    int? cancelledByRequestId,
  }) = _RideConfirmationImpl;

  factory RideConfirmation.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideConfirmation(
      id: jsonSerialization['id'] as int?,
      passengerRequestId: jsonSerialization['passengerRequestId'] as int,
      driverRequestId: jsonSerialization['driverRequestId'] as int,
      status: jsonSerialization['status'] as String,
      confirmedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['confirmedAt'],
      ),
      cancelledAt: jsonSerialization['cancelledAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['cancelledAt'],
            ),
      cancelledByRequestId: jsonSerialization['cancelledByRequestId'] as int?,
    );
  }

  static final t = RideConfirmationTable();

  static const db = RideConfirmationRepository._();

  @override
  int? id;

  /// The passenger's ride request id.
  int passengerRequestId;

  /// The driver's ride request id.
  int driverRequestId;

  /// "confirmed" | "cancelled".
  String status;

  /// When the ride was confirmed (UTC).
  DateTime confirmedAt;

  /// When the ride was cancelled (UTC), if cancelled.
  DateTime? cancelledAt;

  /// The request id of the user who cancelled (passenger or driver request id).
  int? cancelledByRequestId;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideConfirmation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideConfirmation copyWith({
    int? id,
    int? passengerRequestId,
    int? driverRequestId,
    String? status,
    DateTime? confirmedAt,
    DateTime? cancelledAt = const _is.$UndefinedDateTime(),
    int? cancelledByRequestId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideConfirmation',
      if (id != null) 'id': id,
      'passengerRequestId': passengerRequestId,
      'driverRequestId': driverRequestId,
      'status': status,
      'confirmedAt': confirmedAt.toJson(),
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
      if (cancelledByRequestId != null)
        'cancelledByRequestId': cancelledByRequestId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideConfirmation',
      if (id != null) 'id': id,
      'passengerRequestId': passengerRequestId,
      'driverRequestId': driverRequestId,
      'status': status,
      'confirmedAt': confirmedAt.toJson(),
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
      if (cancelledByRequestId != null)
        'cancelledByRequestId': cancelledByRequestId,
    };
  }

  static RideConfirmationInclude include() {
    return RideConfirmationInclude._();
  }

  static RideConfirmationIncludeList includeList({
    _is.WhereExpressionBuilder<RideConfirmationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideConfirmationTable>? orderBy,
    _is.OrderByListBuilder<RideConfirmationTable>? orderByList,
    RideConfirmationInclude? include,
  }) {
    return RideConfirmationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideConfirmation.t),
      orderByList: orderByList?.call(RideConfirmation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideConfirmationImpl extends RideConfirmation {
  _RideConfirmationImpl({
    int? id,
    required int passengerRequestId,
    required int driverRequestId,
    required String status,
    required DateTime confirmedAt,
    DateTime? cancelledAt,
    int? cancelledByRequestId,
  }) : super._(
         id: id,
         passengerRequestId: passengerRequestId,
         driverRequestId: driverRequestId,
         status: status,
         confirmedAt: confirmedAt,
         cancelledAt: cancelledAt,
         cancelledByRequestId: cancelledByRequestId,
       );

  /// Returns a shallow copy of this [RideConfirmation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideConfirmation copyWith({
    Object? id = _Undefined,
    int? passengerRequestId,
    int? driverRequestId,
    String? status,
    DateTime? confirmedAt,
    DateTime? cancelledAt = const _is.$UndefinedDateTime(),
    Object? cancelledByRequestId = _Undefined,
  }) {
    return RideConfirmation(
      id: id is int? ? id : this.id,
      passengerRequestId: passengerRequestId ?? this.passengerRequestId,
      driverRequestId: driverRequestId ?? this.driverRequestId,
      status: status ?? this.status,
      confirmedAt: confirmedAt ?? this.confirmedAt,
      cancelledAt: cancelledAt is _is.UndefinedSentinel
          ? this.cancelledAt
          : cancelledAt,
      cancelledByRequestId: cancelledByRequestId is int?
          ? cancelledByRequestId
          : this.cancelledByRequestId,
    );
  }
}

class RideConfirmationUpdateTable
    extends _is.UpdateTable<RideConfirmationTable> {
  RideConfirmationUpdateTable(super.table);

  _is.ColumnValue<int, int> passengerRequestId(int value) => _is.ColumnValue(
    table.passengerRequestId,
    value,
  );

  _is.ColumnValue<int, int> driverRequestId(int value) => _is.ColumnValue(
    table.driverRequestId,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> confirmedAt(DateTime value) =>
      _is.ColumnValue(
        table.confirmedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> cancelledAt(DateTime? value) =>
      _is.ColumnValue(
        table.cancelledAt,
        value,
      );

  _is.ColumnValue<int, int> cancelledByRequestId(int? value) => _is.ColumnValue(
    table.cancelledByRequestId,
    value,
  );
}

class RideConfirmationTable extends _is.Table<int?> {
  RideConfirmationTable({super.tableRelation})
    : super(tableName: 'ride_confirmation') {
    updateTable = RideConfirmationUpdateTable(this);
    passengerRequestId = _is.ColumnInt(
      'passengerRequestId',
      this,
    );
    driverRequestId = _is.ColumnInt(
      'driverRequestId',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    confirmedAt = _is.ColumnDateTime(
      'confirmedAt',
      this,
    );
    cancelledAt = _is.ColumnDateTime(
      'cancelledAt',
      this,
    );
    cancelledByRequestId = _is.ColumnInt(
      'cancelledByRequestId',
      this,
    );
  }

  late final RideConfirmationUpdateTable updateTable;

  /// The passenger's ride request id.
  late final _is.ColumnInt passengerRequestId;

  /// The driver's ride request id.
  late final _is.ColumnInt driverRequestId;

  /// "confirmed" | "cancelled".
  late final _is.ColumnString status;

  /// When the ride was confirmed (UTC).
  late final _is.ColumnDateTime confirmedAt;

  /// When the ride was cancelled (UTC), if cancelled.
  late final _is.ColumnDateTime cancelledAt;

  /// The request id of the user who cancelled (passenger or driver request id).
  late final _is.ColumnInt cancelledByRequestId;

  @override
  List<_is.Column> get columns => [
    id,
    passengerRequestId,
    driverRequestId,
    status,
    confirmedAt,
    cancelledAt,
    cancelledByRequestId,
  ];
}

class RideConfirmationInclude extends _is.IncludeObject {
  RideConfirmationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideConfirmation.t;
}

class RideConfirmationIncludeList extends _is.IncludeList {
  RideConfirmationIncludeList._({
    _is.WhereExpressionBuilder<RideConfirmationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideConfirmation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideConfirmation.t;
}

class RideConfirmationRepository {
  const RideConfirmationRepository._();

  /// Returns a list of [RideConfirmation]s matching the given query parameters.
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
  Future<List<RideConfirmation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideConfirmationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideConfirmationTable>? orderBy,
    _is.OrderByListBuilder<RideConfirmationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideConfirmation>(
      where: where?.call(RideConfirmation.t),
      orderBy: orderBy?.call(RideConfirmation.t),
      orderByList: orderByList?.call(RideConfirmation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideConfirmation]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideConfirmation.t`.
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
  _ida.Stream<List<RideConfirmation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideConfirmationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideConfirmationTable>? orderBy,
    _is.OrderByListBuilder<RideConfirmationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideConfirmation>(
      where: where?.call(RideConfirmation.t),
      orderBy: orderBy?.call(RideConfirmation.t),
      orderByList: orderByList?.call(RideConfirmation.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideConfirmation] matching the given query parameters.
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
  Future<RideConfirmation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideConfirmationTable>? where,
    int? offset,
    _is.OrderByBuilder<RideConfirmationTable>? orderBy,
    _is.OrderByListBuilder<RideConfirmationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideConfirmation>(
      where: where?.call(RideConfirmation.t),
      orderBy: orderBy?.call(RideConfirmation.t),
      orderByList: orderByList?.call(RideConfirmation.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideConfirmation] by its [id] or null if no such row exists.
  Future<RideConfirmation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideConfirmation>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideConfirmation]s in the list and returns the inserted rows.
  ///
  /// The returned [RideConfirmation]s will have their `id` fields set.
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
  Future<List<RideConfirmation>> insert(
    _is.DatabaseSession session,
    List<RideConfirmation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideConfirmation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideConfirmation] and returns the inserted row.
  ///
  /// The returned [RideConfirmation] will have its `id` field set.
  Future<RideConfirmation> insertRow(
    _is.DatabaseSession session,
    RideConfirmation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideConfirmation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideConfirmation]s in the list and returns the resulting rows.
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
  /// The returned [RideConfirmation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideConfirmation>> upsert(
    _is.DatabaseSession session,
    List<RideConfirmation> rows, {
    required _is.ColumnSelections<RideConfirmationTable> conflictColumns,
    _is.ColumnSelections<RideConfirmationTable>? updateColumns,
    _is.WhereExpressionBuilder<RideConfirmationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideConfirmation>(
      rows,
      conflictColumns: conflictColumns(RideConfirmation.t),
      updateColumns: updateColumns?.call(RideConfirmation.t),
      updateWhere: updateWhere?.call(RideConfirmation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideConfirmation] and returns the resulting row.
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
  /// The returned [RideConfirmation] will have its `id` field set.
  Future<RideConfirmation?> upsertRow(
    _is.DatabaseSession session,
    RideConfirmation row, {
    required _is.ColumnSelections<RideConfirmationTable> conflictColumns,
    _is.ColumnSelections<RideConfirmationTable>? updateColumns,
    _is.WhereExpressionBuilder<RideConfirmationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideConfirmation>(
      row,
      conflictColumns: conflictColumns(RideConfirmation.t),
      updateColumns: updateColumns?.call(RideConfirmation.t),
      updateWhere: updateWhere?.call(RideConfirmation.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideConfirmation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideConfirmation>> update(
    _is.DatabaseSession session,
    List<RideConfirmation> rows, {
    _is.ColumnSelections<RideConfirmationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideConfirmation>(
      rows,
      columns: columns?.call(RideConfirmation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideConfirmation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideConfirmation> updateRow(
    _is.DatabaseSession session,
    RideConfirmation row, {
    _is.ColumnSelections<RideConfirmationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideConfirmation>(
      row,
      columns: columns?.call(RideConfirmation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideConfirmation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideConfirmation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideConfirmationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideConfirmation>(
      id,
      columnValues: columnValues(RideConfirmation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideConfirmation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideConfirmation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideConfirmationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RideConfirmationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideConfirmationTable>? orderBy,
    _is.OrderByListBuilder<RideConfirmationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideConfirmation>(
      columnValues: columnValues(RideConfirmation.t.updateTable),
      where: where(RideConfirmation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideConfirmation.t),
      orderByList: orderByList?.call(RideConfirmation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideConfirmation]s in the list and returns the deleted rows.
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
  Future<List<RideConfirmation>> delete(
    _is.DatabaseSession session,
    List<RideConfirmation> rows, {
    _is.OrderByBuilder<RideConfirmationTable>? orderBy,
    _is.OrderByListBuilder<RideConfirmationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideConfirmation>(
      rows,
      orderBy: orderBy?.call(RideConfirmation.t),
      orderByList: orderByList?.call(RideConfirmation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideConfirmation].
  Future<RideConfirmation> deleteRow(
    _is.DatabaseSession session,
    RideConfirmation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideConfirmation>(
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
  Future<List<RideConfirmation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideConfirmationTable> where,
    _is.OrderByBuilder<RideConfirmationTable>? orderBy,
    _is.OrderByListBuilder<RideConfirmationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideConfirmation>(
      where: where(RideConfirmation.t),
      orderBy: orderBy?.call(RideConfirmation.t),
      orderByList: orderByList?.call(RideConfirmation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideConfirmationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideConfirmation>(
      where: where?.call(RideConfirmation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideConfirmation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideConfirmationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideConfirmation>(
      where: where(RideConfirmation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
