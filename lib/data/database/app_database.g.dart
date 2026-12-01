// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $MedicationRowsTable extends MedicationRows
    with TableInfo<$MedicationRowsTable, MedicationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusChangedAtMeta = const VerificationMeta(
    'statusChangedAt',
  );
  @override
  late final GeneratedColumn<DateTime> statusChangedAt =
      GeneratedColumn<DateTime>(
        'status_changed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _scheduleTypeMeta = const VerificationMeta(
    'scheduleType',
  );
  @override
  late final GeneratedColumn<String> scheduleType = GeneratedColumn<String>(
    'schedule_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timesMeta = const VerificationMeta('times');
  @override
  late final GeneratedColumn<String> times = GeneratedColumn<String>(
    'times',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _intervalHoursMeta = const VerificationMeta(
    'intervalHours',
  );
  @override
  late final GeneratedColumn<int> intervalHours = GeneratedColumn<int>(
    'interval_hours',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(8),
  );
  static const VerificationMeta _weekdaysMeta = const VerificationMeta(
    'weekdays',
  );
  @override
  late final GeneratedColumn<String> weekdays = GeneratedColumn<String>(
    'weekdays',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _pillsRemainingMeta = const VerificationMeta(
    'pillsRemaining',
  );
  @override
  late final GeneratedColumn<int> pillsRemaining = GeneratedColumn<int>(
    'pills_remaining',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accentIndexMeta = const VerificationMeta(
    'accentIndex',
  );
  @override
  late final GeneratedColumn<int> accentIndex = GeneratedColumn<int>(
    'accent_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _visitIdMeta = const VerificationMeta(
    'visitId',
  );
  @override
  late final GeneratedColumn<int> visitId = GeneratedColumn<int>(
    'visit_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _refillAlertedMeta = const VerificationMeta(
    'refillAlerted',
  );
  @override
  late final GeneratedColumn<bool> refillAlerted = GeneratedColumn<bool>(
    'refill_alerted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("refill_alerted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    startDate,
    endDate,
    status,
    statusChangedAt,
    scheduleType,
    times,
    intervalHours,
    weekdays,
    pillsRemaining,
    accentIndex,
    notes,
    visitId,
    refillAlerted,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medication_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedicationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('status_changed_at')) {
      context.handle(
        _statusChangedAtMeta,
        statusChangedAt.isAcceptableOrUnknown(
          data['status_changed_at']!,
          _statusChangedAtMeta,
        ),
      );
    }
    if (data.containsKey('schedule_type')) {
      context.handle(
        _scheduleTypeMeta,
        scheduleType.isAcceptableOrUnknown(
          data['schedule_type']!,
          _scheduleTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduleTypeMeta);
    }
    if (data.containsKey('times')) {
      context.handle(
        _timesMeta,
        times.isAcceptableOrUnknown(data['times']!, _timesMeta),
      );
    }
    if (data.containsKey('interval_hours')) {
      context.handle(
        _intervalHoursMeta,
        intervalHours.isAcceptableOrUnknown(
          data['interval_hours']!,
          _intervalHoursMeta,
        ),
      );
    }
    if (data.containsKey('weekdays')) {
      context.handle(
        _weekdaysMeta,
        weekdays.isAcceptableOrUnknown(data['weekdays']!, _weekdaysMeta),
      );
    }
    if (data.containsKey('pills_remaining')) {
      context.handle(
        _pillsRemainingMeta,
        pillsRemaining.isAcceptableOrUnknown(
          data['pills_remaining']!,
          _pillsRemainingMeta,
        ),
      );
    }
    if (data.containsKey('accent_index')) {
      context.handle(
        _accentIndexMeta,
        accentIndex.isAcceptableOrUnknown(
          data['accent_index']!,
          _accentIndexMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('visit_id')) {
      context.handle(
        _visitIdMeta,
        visitId.isAcceptableOrUnknown(data['visit_id']!, _visitIdMeta),
      );
    }
    if (data.containsKey('refill_alerted')) {
      context.handle(
        _refillAlertedMeta,
        refillAlerted.isAcceptableOrUnknown(
          data['refill_alerted']!,
          _refillAlertedMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicationRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      statusChangedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}status_changed_at'],
      ),
      scheduleType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_type'],
      )!,
      times: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}times'],
      )!,
      intervalHours: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_hours'],
      )!,
      weekdays: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weekdays'],
      )!,
      pillsRemaining: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pills_remaining'],
      ),
      accentIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}accent_index'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      visitId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}visit_id'],
      ),
      refillAlerted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}refill_alerted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MedicationRowsTable createAlias(String alias) {
    return $MedicationRowsTable(attachedDatabase, alias);
  }
}

class MedicationRow extends DataClass implements Insertable<MedicationRow> {
  final int id;
  final String name;
  final DateTime startDate;
  final DateTime? endDate;
  final String status;
  final DateTime? statusChangedAt;
  final String scheduleType;
  final String times;
  final int intervalHours;
  final String weekdays;
  final int? pillsRemaining;
  final int accentIndex;
  final String notes;
  final int? visitId;
  final bool refillAlerted;
  final DateTime createdAt;
  final DateTime updatedAt;
  const MedicationRow({
    required this.id,
    required this.name,
    required this.startDate,
    this.endDate,
    required this.status,
    this.statusChangedAt,
    required this.scheduleType,
    required this.times,
    required this.intervalHours,
    required this.weekdays,
    this.pillsRemaining,
    required this.accentIndex,
    required this.notes,
    this.visitId,
    required this.refillAlerted,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || statusChangedAt != null) {
      map['status_changed_at'] = Variable<DateTime>(statusChangedAt);
    }
    map['schedule_type'] = Variable<String>(scheduleType);
    map['times'] = Variable<String>(times);
    map['interval_hours'] = Variable<int>(intervalHours);
    map['weekdays'] = Variable<String>(weekdays);
    if (!nullToAbsent || pillsRemaining != null) {
      map['pills_remaining'] = Variable<int>(pillsRemaining);
    }
    map['accent_index'] = Variable<int>(accentIndex);
    map['notes'] = Variable<String>(notes);
    if (!nullToAbsent || visitId != null) {
      map['visit_id'] = Variable<int>(visitId);
    }
    map['refill_alerted'] = Variable<bool>(refillAlerted);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MedicationRowsCompanion toCompanion(bool nullToAbsent) {
    return MedicationRowsCompanion(
      id: Value(id),
      name: Value(name),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      status: Value(status),
      statusChangedAt: statusChangedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(statusChangedAt),
      scheduleType: Value(scheduleType),
      times: Value(times),
      intervalHours: Value(intervalHours),
      weekdays: Value(weekdays),
      pillsRemaining: pillsRemaining == null && nullToAbsent
          ? const Value.absent()
          : Value(pillsRemaining),
      accentIndex: Value(accentIndex),
      notes: Value(notes),
      visitId: visitId == null && nullToAbsent
          ? const Value.absent()
          : Value(visitId),
      refillAlerted: Value(refillAlerted),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MedicationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicationRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      status: serializer.fromJson<String>(json['status']),
      statusChangedAt: serializer.fromJson<DateTime?>(json['statusChangedAt']),
      scheduleType: serializer.fromJson<String>(json['scheduleType']),
      times: serializer.fromJson<String>(json['times']),
      intervalHours: serializer.fromJson<int>(json['intervalHours']),
      weekdays: serializer.fromJson<String>(json['weekdays']),
      pillsRemaining: serializer.fromJson<int?>(json['pillsRemaining']),
      accentIndex: serializer.fromJson<int>(json['accentIndex']),
      notes: serializer.fromJson<String>(json['notes']),
      visitId: serializer.fromJson<int?>(json['visitId']),
      refillAlerted: serializer.fromJson<bool>(json['refillAlerted']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'status': serializer.toJson<String>(status),
      'statusChangedAt': serializer.toJson<DateTime?>(statusChangedAt),
      'scheduleType': serializer.toJson<String>(scheduleType),
      'times': serializer.toJson<String>(times),
      'intervalHours': serializer.toJson<int>(intervalHours),
      'weekdays': serializer.toJson<String>(weekdays),
      'pillsRemaining': serializer.toJson<int?>(pillsRemaining),
      'accentIndex': serializer.toJson<int>(accentIndex),
      'notes': serializer.toJson<String>(notes),
      'visitId': serializer.toJson<int?>(visitId),
      'refillAlerted': serializer.toJson<bool>(refillAlerted),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  MedicationRow copyWith({
    int? id,
    String? name,
    DateTime? startDate,
    Value<DateTime?> endDate = const Value.absent(),
    String? status,
    Value<DateTime?> statusChangedAt = const Value.absent(),
    String? scheduleType,
    String? times,
    int? intervalHours,
    String? weekdays,
    Value<int?> pillsRemaining = const Value.absent(),
    int? accentIndex,
    String? notes,
    Value<int?> visitId = const Value.absent(),
    bool? refillAlerted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => MedicationRow(
    id: id ?? this.id,
    name: name ?? this.name,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    status: status ?? this.status,
    statusChangedAt: statusChangedAt.present
        ? statusChangedAt.value
        : this.statusChangedAt,
    scheduleType: scheduleType ?? this.scheduleType,
    times: times ?? this.times,
    intervalHours: intervalHours ?? this.intervalHours,
    weekdays: weekdays ?? this.weekdays,
    pillsRemaining: pillsRemaining.present
        ? pillsRemaining.value
        : this.pillsRemaining,
    accentIndex: accentIndex ?? this.accentIndex,
    notes: notes ?? this.notes,
    visitId: visitId.present ? visitId.value : this.visitId,
    refillAlerted: refillAlerted ?? this.refillAlerted,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MedicationRow copyWithCompanion(MedicationRowsCompanion data) {
    return MedicationRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      status: data.status.present ? data.status.value : this.status,
      statusChangedAt: data.statusChangedAt.present
          ? data.statusChangedAt.value
          : this.statusChangedAt,
      scheduleType: data.scheduleType.present
          ? data.scheduleType.value
          : this.scheduleType,
      times: data.times.present ? data.times.value : this.times,
      intervalHours: data.intervalHours.present
          ? data.intervalHours.value
          : this.intervalHours,
      weekdays: data.weekdays.present ? data.weekdays.value : this.weekdays,
      pillsRemaining: data.pillsRemaining.present
          ? data.pillsRemaining.value
          : this.pillsRemaining,
      accentIndex: data.accentIndex.present
          ? data.accentIndex.value
          : this.accentIndex,
      notes: data.notes.present ? data.notes.value : this.notes,
      visitId: data.visitId.present ? data.visitId.value : this.visitId,
      refillAlerted: data.refillAlerted.present
          ? data.refillAlerted.value
          : this.refillAlerted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicationRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('statusChangedAt: $statusChangedAt, ')
          ..write('scheduleType: $scheduleType, ')
          ..write('times: $times, ')
          ..write('intervalHours: $intervalHours, ')
          ..write('weekdays: $weekdays, ')
          ..write('pillsRemaining: $pillsRemaining, ')
          ..write('accentIndex: $accentIndex, ')
          ..write('notes: $notes, ')
          ..write('visitId: $visitId, ')
          ..write('refillAlerted: $refillAlerted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    startDate,
    endDate,
    status,
    statusChangedAt,
    scheduleType,
    times,
    intervalHours,
    weekdays,
    pillsRemaining,
    accentIndex,
    notes,
    visitId,
    refillAlerted,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicationRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.status == this.status &&
          other.statusChangedAt == this.statusChangedAt &&
          other.scheduleType == this.scheduleType &&
          other.times == this.times &&
          other.intervalHours == this.intervalHours &&
          other.weekdays == this.weekdays &&
          other.pillsRemaining == this.pillsRemaining &&
          other.accentIndex == this.accentIndex &&
          other.notes == this.notes &&
          other.visitId == this.visitId &&
          other.refillAlerted == this.refillAlerted &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MedicationRowsCompanion extends UpdateCompanion<MedicationRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<String> status;
  final Value<DateTime?> statusChangedAt;
  final Value<String> scheduleType;
  final Value<String> times;
  final Value<int> intervalHours;
  final Value<String> weekdays;
  final Value<int?> pillsRemaining;
  final Value<int> accentIndex;
  final Value<String> notes;
  final Value<int?> visitId;
  final Value<bool> refillAlerted;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const MedicationRowsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.status = const Value.absent(),
    this.statusChangedAt = const Value.absent(),
    this.scheduleType = const Value.absent(),
    this.times = const Value.absent(),
    this.intervalHours = const Value.absent(),
    this.weekdays = const Value.absent(),
    this.pillsRemaining = const Value.absent(),
    this.accentIndex = const Value.absent(),
    this.notes = const Value.absent(),
    this.visitId = const Value.absent(),
    this.refillAlerted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MedicationRowsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required DateTime startDate,
    this.endDate = const Value.absent(),
    required String status,
    this.statusChangedAt = const Value.absent(),
    required String scheduleType,
    this.times = const Value.absent(),
    this.intervalHours = const Value.absent(),
    this.weekdays = const Value.absent(),
    this.pillsRemaining = const Value.absent(),
    this.accentIndex = const Value.absent(),
    this.notes = const Value.absent(),
    this.visitId = const Value.absent(),
    this.refillAlerted = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       startDate = Value(startDate),
       status = Value(status),
       scheduleType = Value(scheduleType),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<MedicationRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? status,
    Expression<DateTime>? statusChangedAt,
    Expression<String>? scheduleType,
    Expression<String>? times,
    Expression<int>? intervalHours,
    Expression<String>? weekdays,
    Expression<int>? pillsRemaining,
    Expression<int>? accentIndex,
    Expression<String>? notes,
    Expression<int>? visitId,
    Expression<bool>? refillAlerted,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (status != null) 'status': status,
      if (statusChangedAt != null) 'status_changed_at': statusChangedAt,
      if (scheduleType != null) 'schedule_type': scheduleType,
      if (times != null) 'times': times,
      if (intervalHours != null) 'interval_hours': intervalHours,
      if (weekdays != null) 'weekdays': weekdays,
      if (pillsRemaining != null) 'pills_remaining': pillsRemaining,
      if (accentIndex != null) 'accent_index': accentIndex,
      if (notes != null) 'notes': notes,
      if (visitId != null) 'visit_id': visitId,
      if (refillAlerted != null) 'refill_alerted': refillAlerted,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MedicationRowsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? startDate,
    Value<DateTime?>? endDate,
    Value<String>? status,
    Value<DateTime?>? statusChangedAt,
    Value<String>? scheduleType,
    Value<String>? times,
    Value<int>? intervalHours,
    Value<String>? weekdays,
    Value<int?>? pillsRemaining,
    Value<int>? accentIndex,
    Value<String>? notes,
    Value<int?>? visitId,
    Value<bool>? refillAlerted,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return MedicationRowsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      statusChangedAt: statusChangedAt ?? this.statusChangedAt,
      scheduleType: scheduleType ?? this.scheduleType,
      times: times ?? this.times,
      intervalHours: intervalHours ?? this.intervalHours,
      weekdays: weekdays ?? this.weekdays,
      pillsRemaining: pillsRemaining ?? this.pillsRemaining,
      accentIndex: accentIndex ?? this.accentIndex,
      notes: notes ?? this.notes,
      visitId: visitId ?? this.visitId,
      refillAlerted: refillAlerted ?? this.refillAlerted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (statusChangedAt.present) {
      map['status_changed_at'] = Variable<DateTime>(statusChangedAt.value);
    }
    if (scheduleType.present) {
      map['schedule_type'] = Variable<String>(scheduleType.value);
    }
    if (times.present) {
      map['times'] = Variable<String>(times.value);
    }
    if (intervalHours.present) {
      map['interval_hours'] = Variable<int>(intervalHours.value);
    }
    if (weekdays.present) {
      map['weekdays'] = Variable<String>(weekdays.value);
    }
    if (pillsRemaining.present) {
      map['pills_remaining'] = Variable<int>(pillsRemaining.value);
    }
    if (accentIndex.present) {
      map['accent_index'] = Variable<int>(accentIndex.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (visitId.present) {
      map['visit_id'] = Variable<int>(visitId.value);
    }
    if (refillAlerted.present) {
      map['refill_alerted'] = Variable<bool>(refillAlerted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationRowsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('statusChangedAt: $statusChangedAt, ')
          ..write('scheduleType: $scheduleType, ')
          ..write('times: $times, ')
          ..write('intervalHours: $intervalHours, ')
          ..write('weekdays: $weekdays, ')
          ..write('pillsRemaining: $pillsRemaining, ')
          ..write('accentIndex: $accentIndex, ')
          ..write('notes: $notes, ')
          ..write('visitId: $visitId, ')
          ..write('refillAlerted: $refillAlerted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $PhaseRowsTable extends PhaseRows
    with TableInfo<$PhaseRowsTable, PhaseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PhaseRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _medicationIdMeta = const VerificationMeta(
    'medicationId',
  );
  @override
  late final GeneratedColumn<int> medicationId = GeneratedColumn<int>(
    'medication_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doseMeta = const VerificationMeta('dose');
  @override
  late final GeneratedColumn<double> dose = GeneratedColumn<double>(
    'dose',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationDaysMeta = const VerificationMeta(
    'durationDays',
  );
  @override
  late final GeneratedColumn<int> durationDays = GeneratedColumn<int>(
    'duration_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    medicationId,
    position,
    dose,
    unit,
    durationDays,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'phase_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<PhaseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('medication_id')) {
      context.handle(
        _medicationIdMeta,
        medicationId.isAcceptableOrUnknown(
          data['medication_id']!,
          _medicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('dose')) {
      context.handle(
        _doseMeta,
        dose.isAcceptableOrUnknown(data['dose']!, _doseMeta),
      );
    } else if (isInserting) {
      context.missing(_doseMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('duration_days')) {
      context.handle(
        _durationDaysMeta,
        durationDays.isAcceptableOrUnknown(
          data['duration_days']!,
          _durationDaysMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PhaseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PhaseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      medicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}medication_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      dose: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dose'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      durationDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_days'],
      ),
    );
  }

  @override
  $PhaseRowsTable createAlias(String alias) {
    return $PhaseRowsTable(attachedDatabase, alias);
  }
}

class PhaseRow extends DataClass implements Insertable<PhaseRow> {
  final int id;
  final int medicationId;
  final int position;
  final double dose;
  final String unit;
  final int? durationDays;
  const PhaseRow({
    required this.id,
    required this.medicationId,
    required this.position,
    required this.dose,
    required this.unit,
    this.durationDays,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['medication_id'] = Variable<int>(medicationId);
    map['position'] = Variable<int>(position);
    map['dose'] = Variable<double>(dose);
    map['unit'] = Variable<String>(unit);
    if (!nullToAbsent || durationDays != null) {
      map['duration_days'] = Variable<int>(durationDays);
    }
    return map;
  }

  PhaseRowsCompanion toCompanion(bool nullToAbsent) {
    return PhaseRowsCompanion(
      id: Value(id),
      medicationId: Value(medicationId),
      position: Value(position),
      dose: Value(dose),
      unit: Value(unit),
      durationDays: durationDays == null && nullToAbsent
          ? const Value.absent()
          : Value(durationDays),
    );
  }

  factory PhaseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PhaseRow(
      id: serializer.fromJson<int>(json['id']),
      medicationId: serializer.fromJson<int>(json['medicationId']),
      position: serializer.fromJson<int>(json['position']),
      dose: serializer.fromJson<double>(json['dose']),
      unit: serializer.fromJson<String>(json['unit']),
      durationDays: serializer.fromJson<int?>(json['durationDays']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'medicationId': serializer.toJson<int>(medicationId),
      'position': serializer.toJson<int>(position),
      'dose': serializer.toJson<double>(dose),
      'unit': serializer.toJson<String>(unit),
      'durationDays': serializer.toJson<int?>(durationDays),
    };
  }

  PhaseRow copyWith({
    int? id,
    int? medicationId,
    int? position,
    double? dose,
    String? unit,
    Value<int?> durationDays = const Value.absent(),
  }) => PhaseRow(
    id: id ?? this.id,
    medicationId: medicationId ?? this.medicationId,
    position: position ?? this.position,
    dose: dose ?? this.dose,
    unit: unit ?? this.unit,
    durationDays: durationDays.present ? durationDays.value : this.durationDays,
  );
  PhaseRow copyWithCompanion(PhaseRowsCompanion data) {
    return PhaseRow(
      id: data.id.present ? data.id.value : this.id,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      position: data.position.present ? data.position.value : this.position,
      dose: data.dose.present ? data.dose.value : this.dose,
      unit: data.unit.present ? data.unit.value : this.unit,
      durationDays: data.durationDays.present
          ? data.durationDays.value
          : this.durationDays,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PhaseRow(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('position: $position, ')
          ..write('dose: $dose, ')
          ..write('unit: $unit, ')
          ..write('durationDays: $durationDays')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, medicationId, position, dose, unit, durationDays);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PhaseRow &&
          other.id == this.id &&
          other.medicationId == this.medicationId &&
          other.position == this.position &&
          other.dose == this.dose &&
          other.unit == this.unit &&
          other.durationDays == this.durationDays);
}

class PhaseRowsCompanion extends UpdateCompanion<PhaseRow> {
  final Value<int> id;
  final Value<int> medicationId;
  final Value<int> position;
  final Value<double> dose;
  final Value<String> unit;
  final Value<int?> durationDays;
  const PhaseRowsCompanion({
    this.id = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.position = const Value.absent(),
    this.dose = const Value.absent(),
    this.unit = const Value.absent(),
    this.durationDays = const Value.absent(),
  });
  PhaseRowsCompanion.insert({
    this.id = const Value.absent(),
    required int medicationId,
    required int position,
    required double dose,
    required String unit,
    this.durationDays = const Value.absent(),
  }) : medicationId = Value(medicationId),
       position = Value(position),
       dose = Value(dose),
       unit = Value(unit);
  static Insertable<PhaseRow> custom({
    Expression<int>? id,
    Expression<int>? medicationId,
    Expression<int>? position,
    Expression<double>? dose,
    Expression<String>? unit,
    Expression<int>? durationDays,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (medicationId != null) 'medication_id': medicationId,
      if (position != null) 'position': position,
      if (dose != null) 'dose': dose,
      if (unit != null) 'unit': unit,
      if (durationDays != null) 'duration_days': durationDays,
    });
  }

  PhaseRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? medicationId,
    Value<int>? position,
    Value<double>? dose,
    Value<String>? unit,
    Value<int?>? durationDays,
  }) {
    return PhaseRowsCompanion(
      id: id ?? this.id,
      medicationId: medicationId ?? this.medicationId,
      position: position ?? this.position,
      dose: dose ?? this.dose,
      unit: unit ?? this.unit,
      durationDays: durationDays ?? this.durationDays,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<int>(medicationId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (dose.present) {
      map['dose'] = Variable<double>(dose.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (durationDays.present) {
      map['duration_days'] = Variable<int>(durationDays.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PhaseRowsCompanion(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('position: $position, ')
          ..write('dose: $dose, ')
          ..write('unit: $unit, ')
          ..write('durationDays: $durationDays')
          ..write(')'))
        .toString();
  }
}

class $DoseLogRowsTable extends DoseLogRows
    with TableInfo<$DoseLogRowsTable, DoseLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoseLogRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _medicationIdMeta = const VerificationMeta(
    'medicationId',
  );
  @override
  late final GeneratedColumn<int> medicationId = GeneratedColumn<int>(
    'medication_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledAtMeta = const VerificationMeta(
    'scheduledAt',
  );
  @override
  late final GeneratedColumn<DateTime> scheduledAt = GeneratedColumn<DateTime>(
    'scheduled_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _doseMeta = const VerificationMeta('dose');
  @override
  late final GeneratedColumn<double> dose = GeneratedColumn<double>(
    'dose',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phaseIndexMeta = const VerificationMeta(
    'phaseIndex',
  );
  @override
  late final GeneratedColumn<int> phaseIndex = GeneratedColumn<int>(
    'phase_index',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stockDecrementedMeta = const VerificationMeta(
    'stockDecremented',
  );
  @override
  late final GeneratedColumn<bool> stockDecremented = GeneratedColumn<bool>(
    'stock_decremented',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("stock_decremented" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    medicationId,
    scheduledAt,
    status,
    takenAt,
    dose,
    unit,
    phaseIndex,
    stockDecremented,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dose_log_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<DoseLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('medication_id')) {
      context.handle(
        _medicationIdMeta,
        medicationId.isAcceptableOrUnknown(
          data['medication_id']!,
          _medicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('scheduled_at')) {
      context.handle(
        _scheduledAtMeta,
        scheduledAt.isAcceptableOrUnknown(
          data['scheduled_at']!,
          _scheduledAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledAtMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    }
    if (data.containsKey('dose')) {
      context.handle(
        _doseMeta,
        dose.isAcceptableOrUnknown(data['dose']!, _doseMeta),
      );
    } else if (isInserting) {
      context.missing(_doseMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('phase_index')) {
      context.handle(
        _phaseIndexMeta,
        phaseIndex.isAcceptableOrUnknown(data['phase_index']!, _phaseIndexMeta),
      );
    }
    if (data.containsKey('stock_decremented')) {
      context.handle(
        _stockDecrementedMeta,
        stockDecremented.isAcceptableOrUnknown(
          data['stock_decremented']!,
          _stockDecrementedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {medicationId, scheduledAt},
  ];
  @override
  DoseLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DoseLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      medicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}medication_id'],
      )!,
      scheduledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}scheduled_at'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      ),
      dose: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dose'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      phaseIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}phase_index'],
      ),
      stockDecremented: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}stock_decremented'],
      )!,
    );
  }

  @override
  $DoseLogRowsTable createAlias(String alias) {
    return $DoseLogRowsTable(attachedDatabase, alias);
  }
}

class DoseLogRow extends DataClass implements Insertable<DoseLogRow> {
  final int id;
  final int medicationId;
  final DateTime scheduledAt;
  final String status;
  final DateTime? takenAt;
  final double dose;
  final String unit;
  final int? phaseIndex;
  final bool stockDecremented;
  const DoseLogRow({
    required this.id,
    required this.medicationId,
    required this.scheduledAt,
    required this.status,
    this.takenAt,
    required this.dose,
    required this.unit,
    this.phaseIndex,
    required this.stockDecremented,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['medication_id'] = Variable<int>(medicationId);
    map['scheduled_at'] = Variable<DateTime>(scheduledAt);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || takenAt != null) {
      map['taken_at'] = Variable<DateTime>(takenAt);
    }
    map['dose'] = Variable<double>(dose);
    map['unit'] = Variable<String>(unit);
    if (!nullToAbsent || phaseIndex != null) {
      map['phase_index'] = Variable<int>(phaseIndex);
    }
    map['stock_decremented'] = Variable<bool>(stockDecremented);
    return map;
  }

  DoseLogRowsCompanion toCompanion(bool nullToAbsent) {
    return DoseLogRowsCompanion(
      id: Value(id),
      medicationId: Value(medicationId),
      scheduledAt: Value(scheduledAt),
      status: Value(status),
      takenAt: takenAt == null && nullToAbsent
          ? const Value.absent()
          : Value(takenAt),
      dose: Value(dose),
      unit: Value(unit),
      phaseIndex: phaseIndex == null && nullToAbsent
          ? const Value.absent()
          : Value(phaseIndex),
      stockDecremented: Value(stockDecremented),
    );
  }

  factory DoseLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DoseLogRow(
      id: serializer.fromJson<int>(json['id']),
      medicationId: serializer.fromJson<int>(json['medicationId']),
      scheduledAt: serializer.fromJson<DateTime>(json['scheduledAt']),
      status: serializer.fromJson<String>(json['status']),
      takenAt: serializer.fromJson<DateTime?>(json['takenAt']),
      dose: serializer.fromJson<double>(json['dose']),
      unit: serializer.fromJson<String>(json['unit']),
      phaseIndex: serializer.fromJson<int?>(json['phaseIndex']),
      stockDecremented: serializer.fromJson<bool>(json['stockDecremented']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'medicationId': serializer.toJson<int>(medicationId),
      'scheduledAt': serializer.toJson<DateTime>(scheduledAt),
      'status': serializer.toJson<String>(status),
      'takenAt': serializer.toJson<DateTime?>(takenAt),
      'dose': serializer.toJson<double>(dose),
      'unit': serializer.toJson<String>(unit),
      'phaseIndex': serializer.toJson<int?>(phaseIndex),
      'stockDecremented': serializer.toJson<bool>(stockDecremented),
    };
  }

  DoseLogRow copyWith({
    int? id,
    int? medicationId,
    DateTime? scheduledAt,
    String? status,
    Value<DateTime?> takenAt = const Value.absent(),
    double? dose,
    String? unit,
    Value<int?> phaseIndex = const Value.absent(),
    bool? stockDecremented,
  }) => DoseLogRow(
    id: id ?? this.id,
    medicationId: medicationId ?? this.medicationId,
    scheduledAt: scheduledAt ?? this.scheduledAt,
    status: status ?? this.status,
    takenAt: takenAt.present ? takenAt.value : this.takenAt,
    dose: dose ?? this.dose,
    unit: unit ?? this.unit,
    phaseIndex: phaseIndex.present ? phaseIndex.value : this.phaseIndex,
    stockDecremented: stockDecremented ?? this.stockDecremented,
  );
  DoseLogRow copyWithCompanion(DoseLogRowsCompanion data) {
    return DoseLogRow(
      id: data.id.present ? data.id.value : this.id,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      scheduledAt: data.scheduledAt.present
          ? data.scheduledAt.value
          : this.scheduledAt,
      status: data.status.present ? data.status.value : this.status,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      dose: data.dose.present ? data.dose.value : this.dose,
      unit: data.unit.present ? data.unit.value : this.unit,
      phaseIndex: data.phaseIndex.present
          ? data.phaseIndex.value
          : this.phaseIndex,
      stockDecremented: data.stockDecremented.present
          ? data.stockDecremented.value
          : this.stockDecremented,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DoseLogRow(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('status: $status, ')
          ..write('takenAt: $takenAt, ')
          ..write('dose: $dose, ')
          ..write('unit: $unit, ')
          ..write('phaseIndex: $phaseIndex, ')
          ..write('stockDecremented: $stockDecremented')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    medicationId,
    scheduledAt,
    status,
    takenAt,
    dose,
    unit,
    phaseIndex,
    stockDecremented,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DoseLogRow &&
          other.id == this.id &&
          other.medicationId == this.medicationId &&
          other.scheduledAt == this.scheduledAt &&
          other.status == this.status &&
          other.takenAt == this.takenAt &&
          other.dose == this.dose &&
          other.unit == this.unit &&
          other.phaseIndex == this.phaseIndex &&
          other.stockDecremented == this.stockDecremented);
}

class DoseLogRowsCompanion extends UpdateCompanion<DoseLogRow> {
  final Value<int> id;
  final Value<int> medicationId;
  final Value<DateTime> scheduledAt;
  final Value<String> status;
  final Value<DateTime?> takenAt;
  final Value<double> dose;
  final Value<String> unit;
  final Value<int?> phaseIndex;
  final Value<bool> stockDecremented;
  const DoseLogRowsCompanion({
    this.id = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.scheduledAt = const Value.absent(),
    this.status = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.dose = const Value.absent(),
    this.unit = const Value.absent(),
    this.phaseIndex = const Value.absent(),
    this.stockDecremented = const Value.absent(),
  });
  DoseLogRowsCompanion.insert({
    this.id = const Value.absent(),
    required int medicationId,
    required DateTime scheduledAt,
    required String status,
    this.takenAt = const Value.absent(),
    required double dose,
    required String unit,
    this.phaseIndex = const Value.absent(),
    this.stockDecremented = const Value.absent(),
  }) : medicationId = Value(medicationId),
       scheduledAt = Value(scheduledAt),
       status = Value(status),
       dose = Value(dose),
       unit = Value(unit);
  static Insertable<DoseLogRow> custom({
    Expression<int>? id,
    Expression<int>? medicationId,
    Expression<DateTime>? scheduledAt,
    Expression<String>? status,
    Expression<DateTime>? takenAt,
    Expression<double>? dose,
    Expression<String>? unit,
    Expression<int>? phaseIndex,
    Expression<bool>? stockDecremented,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (medicationId != null) 'medication_id': medicationId,
      if (scheduledAt != null) 'scheduled_at': scheduledAt,
      if (status != null) 'status': status,
      if (takenAt != null) 'taken_at': takenAt,
      if (dose != null) 'dose': dose,
      if (unit != null) 'unit': unit,
      if (phaseIndex != null) 'phase_index': phaseIndex,
      if (stockDecremented != null) 'stock_decremented': stockDecremented,
    });
  }

  DoseLogRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? medicationId,
    Value<DateTime>? scheduledAt,
    Value<String>? status,
    Value<DateTime?>? takenAt,
    Value<double>? dose,
    Value<String>? unit,
    Value<int?>? phaseIndex,
    Value<bool>? stockDecremented,
  }) {
    return DoseLogRowsCompanion(
      id: id ?? this.id,
      medicationId: medicationId ?? this.medicationId,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      status: status ?? this.status,
      takenAt: takenAt ?? this.takenAt,
      dose: dose ?? this.dose,
      unit: unit ?? this.unit,
      phaseIndex: phaseIndex ?? this.phaseIndex,
      stockDecremented: stockDecremented ?? this.stockDecremented,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<int>(medicationId.value);
    }
    if (scheduledAt.present) {
      map['scheduled_at'] = Variable<DateTime>(scheduledAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (dose.present) {
      map['dose'] = Variable<double>(dose.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (phaseIndex.present) {
      map['phase_index'] = Variable<int>(phaseIndex.value);
    }
    if (stockDecremented.present) {
      map['stock_decremented'] = Variable<bool>(stockDecremented.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DoseLogRowsCompanion(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('status: $status, ')
          ..write('takenAt: $takenAt, ')
          ..write('dose: $dose, ')
          ..write('unit: $unit, ')
          ..write('phaseIndex: $phaseIndex, ')
          ..write('stockDecremented: $stockDecremented')
          ..write(')'))
        .toString();
  }
}

class $DoctorRowsTable extends DoctorRows
    with TableInfo<$DoctorRowsTable, DoctorRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoctorRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _specialtyMeta = const VerificationMeta(
    'specialty',
  );
  @override
  late final GeneratedColumn<String> specialty = GeneratedColumn<String>(
    'specialty',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _clinicMeta = const VerificationMeta('clinic');
  @override
  late final GeneratedColumn<String> clinic = GeneratedColumn<String>(
    'clinic',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    specialty,
    clinic,
    phone,
    address,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'doctor_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<DoctorRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('specialty')) {
      context.handle(
        _specialtyMeta,
        specialty.isAcceptableOrUnknown(data['specialty']!, _specialtyMeta),
      );
    }
    if (data.containsKey('clinic')) {
      context.handle(
        _clinicMeta,
        clinic.isAcceptableOrUnknown(data['clinic']!, _clinicMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DoctorRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DoctorRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      specialty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}specialty'],
      )!,
      clinic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clinic'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $DoctorRowsTable createAlias(String alias) {
    return $DoctorRowsTable(attachedDatabase, alias);
  }
}

class DoctorRow extends DataClass implements Insertable<DoctorRow> {
  final int id;
  final String name;
  final String specialty;
  final String clinic;
  final String phone;
  final String address;
  final String notes;
  final DateTime createdAt;
  const DoctorRow({
    required this.id,
    required this.name,
    required this.specialty,
    required this.clinic,
    required this.phone,
    required this.address,
    required this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['specialty'] = Variable<String>(specialty);
    map['clinic'] = Variable<String>(clinic);
    map['phone'] = Variable<String>(phone);
    map['address'] = Variable<String>(address);
    map['notes'] = Variable<String>(notes);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DoctorRowsCompanion toCompanion(bool nullToAbsent) {
    return DoctorRowsCompanion(
      id: Value(id),
      name: Value(name),
      specialty: Value(specialty),
      clinic: Value(clinic),
      phone: Value(phone),
      address: Value(address),
      notes: Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory DoctorRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DoctorRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      specialty: serializer.fromJson<String>(json['specialty']),
      clinic: serializer.fromJson<String>(json['clinic']),
      phone: serializer.fromJson<String>(json['phone']),
      address: serializer.fromJson<String>(json['address']),
      notes: serializer.fromJson<String>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'specialty': serializer.toJson<String>(specialty),
      'clinic': serializer.toJson<String>(clinic),
      'phone': serializer.toJson<String>(phone),
      'address': serializer.toJson<String>(address),
      'notes': serializer.toJson<String>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  DoctorRow copyWith({
    int? id,
    String? name,
    String? specialty,
    String? clinic,
    String? phone,
    String? address,
    String? notes,
    DateTime? createdAt,
  }) => DoctorRow(
    id: id ?? this.id,
    name: name ?? this.name,
    specialty: specialty ?? this.specialty,
    clinic: clinic ?? this.clinic,
    phone: phone ?? this.phone,
    address: address ?? this.address,
    notes: notes ?? this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  DoctorRow copyWithCompanion(DoctorRowsCompanion data) {
    return DoctorRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      specialty: data.specialty.present ? data.specialty.value : this.specialty,
      clinic: data.clinic.present ? data.clinic.value : this.clinic,
      phone: data.phone.present ? data.phone.value : this.phone,
      address: data.address.present ? data.address.value : this.address,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DoctorRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('specialty: $specialty, ')
          ..write('clinic: $clinic, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    specialty,
    clinic,
    phone,
    address,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DoctorRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.specialty == this.specialty &&
          other.clinic == this.clinic &&
          other.phone == this.phone &&
          other.address == this.address &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class DoctorRowsCompanion extends UpdateCompanion<DoctorRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> specialty;
  final Value<String> clinic;
  final Value<String> phone;
  final Value<String> address;
  final Value<String> notes;
  final Value<DateTime> createdAt;
  const DoctorRowsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.specialty = const Value.absent(),
    this.clinic = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  DoctorRowsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.specialty = const Value.absent(),
    this.clinic = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
  }) : name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<DoctorRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? specialty,
    Expression<String>? clinic,
    Expression<String>? phone,
    Expression<String>? address,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (specialty != null) 'specialty': specialty,
      if (clinic != null) 'clinic': clinic,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  DoctorRowsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? specialty,
    Value<String>? clinic,
    Value<String>? phone,
    Value<String>? address,
    Value<String>? notes,
    Value<DateTime>? createdAt,
  }) {
    return DoctorRowsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      specialty: specialty ?? this.specialty,
      clinic: clinic ?? this.clinic,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (specialty.present) {
      map['specialty'] = Variable<String>(specialty.value);
    }
    if (clinic.present) {
      map['clinic'] = Variable<String>(clinic.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DoctorRowsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('specialty: $specialty, ')
          ..write('clinic: $clinic, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $VisitRowsTable extends VisitRows
    with TableInfo<$VisitRowsTable, VisitRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VisitRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _doctorIdMeta = const VerificationMeta(
    'doctorId',
  );
  @override
  late final GeneratedColumn<int> doctorId = GeneratedColumn<int>(
    'doctor_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _nextVisitDateMeta = const VerificationMeta(
    'nextVisitDate',
  );
  @override
  late final GeneratedColumn<DateTime> nextVisitDate =
      GeneratedColumn<DateTime>(
        'next_visit_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    doctorId,
    date,
    reason,
    notes,
    nextVisitDate,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'visit_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<VisitRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('doctor_id')) {
      context.handle(
        _doctorIdMeta,
        doctorId.isAcceptableOrUnknown(data['doctor_id']!, _doctorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_doctorIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('next_visit_date')) {
      context.handle(
        _nextVisitDateMeta,
        nextVisitDate.isAcceptableOrUnknown(
          data['next_visit_date']!,
          _nextVisitDateMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VisitRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VisitRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      doctorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}doctor_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      nextVisitDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_visit_date'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $VisitRowsTable createAlias(String alias) {
    return $VisitRowsTable(attachedDatabase, alias);
  }
}

class VisitRow extends DataClass implements Insertable<VisitRow> {
  final int id;
  final int doctorId;
  final DateTime date;
  final String reason;
  final String notes;
  final DateTime? nextVisitDate;
  final DateTime createdAt;
  const VisitRow({
    required this.id,
    required this.doctorId,
    required this.date,
    required this.reason,
    required this.notes,
    this.nextVisitDate,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['doctor_id'] = Variable<int>(doctorId);
    map['date'] = Variable<DateTime>(date);
    map['reason'] = Variable<String>(reason);
    map['notes'] = Variable<String>(notes);
    if (!nullToAbsent || nextVisitDate != null) {
      map['next_visit_date'] = Variable<DateTime>(nextVisitDate);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  VisitRowsCompanion toCompanion(bool nullToAbsent) {
    return VisitRowsCompanion(
      id: Value(id),
      doctorId: Value(doctorId),
      date: Value(date),
      reason: Value(reason),
      notes: Value(notes),
      nextVisitDate: nextVisitDate == null && nullToAbsent
          ? const Value.absent()
          : Value(nextVisitDate),
      createdAt: Value(createdAt),
    );
  }

  factory VisitRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VisitRow(
      id: serializer.fromJson<int>(json['id']),
      doctorId: serializer.fromJson<int>(json['doctorId']),
      date: serializer.fromJson<DateTime>(json['date']),
      reason: serializer.fromJson<String>(json['reason']),
      notes: serializer.fromJson<String>(json['notes']),
      nextVisitDate: serializer.fromJson<DateTime?>(json['nextVisitDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'doctorId': serializer.toJson<int>(doctorId),
      'date': serializer.toJson<DateTime>(date),
      'reason': serializer.toJson<String>(reason),
      'notes': serializer.toJson<String>(notes),
      'nextVisitDate': serializer.toJson<DateTime?>(nextVisitDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  VisitRow copyWith({
    int? id,
    int? doctorId,
    DateTime? date,
    String? reason,
    String? notes,
    Value<DateTime?> nextVisitDate = const Value.absent(),
    DateTime? createdAt,
  }) => VisitRow(
    id: id ?? this.id,
    doctorId: doctorId ?? this.doctorId,
    date: date ?? this.date,
    reason: reason ?? this.reason,
    notes: notes ?? this.notes,
    nextVisitDate: nextVisitDate.present
        ? nextVisitDate.value
        : this.nextVisitDate,
    createdAt: createdAt ?? this.createdAt,
  );
  VisitRow copyWithCompanion(VisitRowsCompanion data) {
    return VisitRow(
      id: data.id.present ? data.id.value : this.id,
      doctorId: data.doctorId.present ? data.doctorId.value : this.doctorId,
      date: data.date.present ? data.date.value : this.date,
      reason: data.reason.present ? data.reason.value : this.reason,
      notes: data.notes.present ? data.notes.value : this.notes,
      nextVisitDate: data.nextVisitDate.present
          ? data.nextVisitDate.value
          : this.nextVisitDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VisitRow(')
          ..write('id: $id, ')
          ..write('doctorId: $doctorId, ')
          ..write('date: $date, ')
          ..write('reason: $reason, ')
          ..write('notes: $notes, ')
          ..write('nextVisitDate: $nextVisitDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, doctorId, date, reason, notes, nextVisitDate, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VisitRow &&
          other.id == this.id &&
          other.doctorId == this.doctorId &&
          other.date == this.date &&
          other.reason == this.reason &&
          other.notes == this.notes &&
          other.nextVisitDate == this.nextVisitDate &&
          other.createdAt == this.createdAt);
}

class VisitRowsCompanion extends UpdateCompanion<VisitRow> {
  final Value<int> id;
  final Value<int> doctorId;
  final Value<DateTime> date;
  final Value<String> reason;
  final Value<String> notes;
  final Value<DateTime?> nextVisitDate;
  final Value<DateTime> createdAt;
  const VisitRowsCompanion({
    this.id = const Value.absent(),
    this.doctorId = const Value.absent(),
    this.date = const Value.absent(),
    this.reason = const Value.absent(),
    this.notes = const Value.absent(),
    this.nextVisitDate = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  VisitRowsCompanion.insert({
    this.id = const Value.absent(),
    required int doctorId,
    required DateTime date,
    this.reason = const Value.absent(),
    this.notes = const Value.absent(),
    this.nextVisitDate = const Value.absent(),
    required DateTime createdAt,
  }) : doctorId = Value(doctorId),
       date = Value(date),
       createdAt = Value(createdAt);
  static Insertable<VisitRow> custom({
    Expression<int>? id,
    Expression<int>? doctorId,
    Expression<DateTime>? date,
    Expression<String>? reason,
    Expression<String>? notes,
    Expression<DateTime>? nextVisitDate,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (doctorId != null) 'doctor_id': doctorId,
      if (date != null) 'date': date,
      if (reason != null) 'reason': reason,
      if (notes != null) 'notes': notes,
      if (nextVisitDate != null) 'next_visit_date': nextVisitDate,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  VisitRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? doctorId,
    Value<DateTime>? date,
    Value<String>? reason,
    Value<String>? notes,
    Value<DateTime?>? nextVisitDate,
    Value<DateTime>? createdAt,
  }) {
    return VisitRowsCompanion(
      id: id ?? this.id,
      doctorId: doctorId ?? this.doctorId,
      date: date ?? this.date,
      reason: reason ?? this.reason,
      notes: notes ?? this.notes,
      nextVisitDate: nextVisitDate ?? this.nextVisitDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (doctorId.present) {
      map['doctor_id'] = Variable<int>(doctorId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (nextVisitDate.present) {
      map['next_visit_date'] = Variable<DateTime>(nextVisitDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VisitRowsCompanion(')
          ..write('id: $id, ')
          ..write('doctorId: $doctorId, ')
          ..write('date: $date, ')
          ..write('reason: $reason, ')
          ..write('notes: $notes, ')
          ..write('nextVisitDate: $nextVisitDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $VisitPhotoRowsTable extends VisitPhotoRows
    with TableInfo<$VisitPhotoRowsTable, VisitPhotoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VisitPhotoRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _visitIdMeta = const VerificationMeta(
    'visitId',
  );
  @override
  late final GeneratedColumn<int> visitId = GeneratedColumn<int>(
    'visit_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, visitId, path, position];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'visit_photo_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<VisitPhotoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('visit_id')) {
      context.handle(
        _visitIdMeta,
        visitId.isAcceptableOrUnknown(data['visit_id']!, _visitIdMeta),
      );
    } else if (isInserting) {
      context.missing(_visitIdMeta);
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VisitPhotoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VisitPhotoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      visitId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}visit_id'],
      )!,
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  $VisitPhotoRowsTable createAlias(String alias) {
    return $VisitPhotoRowsTable(attachedDatabase, alias);
  }
}

class VisitPhotoRow extends DataClass implements Insertable<VisitPhotoRow> {
  final int id;
  final int visitId;
  final String path;
  final int position;
  const VisitPhotoRow({
    required this.id,
    required this.visitId,
    required this.path,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['visit_id'] = Variable<int>(visitId);
    map['path'] = Variable<String>(path);
    map['position'] = Variable<int>(position);
    return map;
  }

  VisitPhotoRowsCompanion toCompanion(bool nullToAbsent) {
    return VisitPhotoRowsCompanion(
      id: Value(id),
      visitId: Value(visitId),
      path: Value(path),
      position: Value(position),
    );
  }

  factory VisitPhotoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VisitPhotoRow(
      id: serializer.fromJson<int>(json['id']),
      visitId: serializer.fromJson<int>(json['visitId']),
      path: serializer.fromJson<String>(json['path']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'visitId': serializer.toJson<int>(visitId),
      'path': serializer.toJson<String>(path),
      'position': serializer.toJson<int>(position),
    };
  }

  VisitPhotoRow copyWith({
    int? id,
    int? visitId,
    String? path,
    int? position,
  }) => VisitPhotoRow(
    id: id ?? this.id,
    visitId: visitId ?? this.visitId,
    path: path ?? this.path,
    position: position ?? this.position,
  );
  VisitPhotoRow copyWithCompanion(VisitPhotoRowsCompanion data) {
    return VisitPhotoRow(
      id: data.id.present ? data.id.value : this.id,
      visitId: data.visitId.present ? data.visitId.value : this.visitId,
      path: data.path.present ? data.path.value : this.path,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VisitPhotoRow(')
          ..write('id: $id, ')
          ..write('visitId: $visitId, ')
          ..write('path: $path, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, visitId, path, position);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VisitPhotoRow &&
          other.id == this.id &&
          other.visitId == this.visitId &&
          other.path == this.path &&
          other.position == this.position);
}

class VisitPhotoRowsCompanion extends UpdateCompanion<VisitPhotoRow> {
  final Value<int> id;
  final Value<int> visitId;
  final Value<String> path;
  final Value<int> position;
  const VisitPhotoRowsCompanion({
    this.id = const Value.absent(),
    this.visitId = const Value.absent(),
    this.path = const Value.absent(),
    this.position = const Value.absent(),
  });
  VisitPhotoRowsCompanion.insert({
    this.id = const Value.absent(),
    required int visitId,
    required String path,
    required int position,
  }) : visitId = Value(visitId),
       path = Value(path),
       position = Value(position);
  static Insertable<VisitPhotoRow> custom({
    Expression<int>? id,
    Expression<int>? visitId,
    Expression<String>? path,
    Expression<int>? position,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (visitId != null) 'visit_id': visitId,
      if (path != null) 'path': path,
      if (position != null) 'position': position,
    });
  }

  VisitPhotoRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? visitId,
    Value<String>? path,
    Value<int>? position,
  }) {
    return VisitPhotoRowsCompanion(
      id: id ?? this.id,
      visitId: visitId ?? this.visitId,
      path: path ?? this.path,
      position: position ?? this.position,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (visitId.present) {
      map['visit_id'] = Variable<int>(visitId.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VisitPhotoRowsCompanion(')
          ..write('id: $id, ')
          ..write('visitId: $visitId, ')
          ..write('path: $path, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MedicationRowsTable medicationRows = $MedicationRowsTable(this);
  late final $PhaseRowsTable phaseRows = $PhaseRowsTable(this);
  late final $DoseLogRowsTable doseLogRows = $DoseLogRowsTable(this);
  late final $DoctorRowsTable doctorRows = $DoctorRowsTable(this);
  late final $VisitRowsTable visitRows = $VisitRowsTable(this);
  late final $VisitPhotoRowsTable visitPhotoRows = $VisitPhotoRowsTable(this);
  late final MedicationDao medicationDao = MedicationDao(this as AppDatabase);
  late final DoseDao doseDao = DoseDao(this as AppDatabase);
  late final DoctorDao doctorDao = DoctorDao(this as AppDatabase);
  late final VisitDao visitDao = VisitDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    medicationRows,
    phaseRows,
    doseLogRows,
    doctorRows,
    visitRows,
    visitPhotoRows,
  ];
}

typedef $$MedicationRowsTableCreateCompanionBuilder =
    MedicationRowsCompanion Function({
      Value<int> id,
      required String name,
      required DateTime startDate,
      Value<DateTime?> endDate,
      required String status,
      Value<DateTime?> statusChangedAt,
      required String scheduleType,
      Value<String> times,
      Value<int> intervalHours,
      Value<String> weekdays,
      Value<int?> pillsRemaining,
      Value<int> accentIndex,
      Value<String> notes,
      Value<int?> visitId,
      Value<bool> refillAlerted,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$MedicationRowsTableUpdateCompanionBuilder =
    MedicationRowsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime> startDate,
      Value<DateTime?> endDate,
      Value<String> status,
      Value<DateTime?> statusChangedAt,
      Value<String> scheduleType,
      Value<String> times,
      Value<int> intervalHours,
      Value<String> weekdays,
      Value<int?> pillsRemaining,
      Value<int> accentIndex,
      Value<String> notes,
      Value<int?> visitId,
      Value<bool> refillAlerted,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$MedicationRowsTableFilterComposer
    extends Composer<_$AppDatabase, $MedicationRowsTable> {
  $$MedicationRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get statusChangedAt => $composableBuilder(
    column: $table.statusChangedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get times => $composableBuilder(
    column: $table.times,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalHours => $composableBuilder(
    column: $table.intervalHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weekdays => $composableBuilder(
    column: $table.weekdays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pillsRemaining => $composableBuilder(
    column: $table.pillsRemaining,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get accentIndex => $composableBuilder(
    column: $table.accentIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get visitId => $composableBuilder(
    column: $table.visitId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get refillAlerted => $composableBuilder(
    column: $table.refillAlerted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MedicationRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicationRowsTable> {
  $$MedicationRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get statusChangedAt => $composableBuilder(
    column: $table.statusChangedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get times => $composableBuilder(
    column: $table.times,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalHours => $composableBuilder(
    column: $table.intervalHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weekdays => $composableBuilder(
    column: $table.weekdays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pillsRemaining => $composableBuilder(
    column: $table.pillsRemaining,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get accentIndex => $composableBuilder(
    column: $table.accentIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get visitId => $composableBuilder(
    column: $table.visitId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get refillAlerted => $composableBuilder(
    column: $table.refillAlerted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MedicationRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicationRowsTable> {
  $$MedicationRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get statusChangedAt => $composableBuilder(
    column: $table.statusChangedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get times =>
      $composableBuilder(column: $table.times, builder: (column) => column);

  GeneratedColumn<int> get intervalHours => $composableBuilder(
    column: $table.intervalHours,
    builder: (column) => column,
  );

  GeneratedColumn<String> get weekdays =>
      $composableBuilder(column: $table.weekdays, builder: (column) => column);

  GeneratedColumn<int> get pillsRemaining => $composableBuilder(
    column: $table.pillsRemaining,
    builder: (column) => column,
  );

  GeneratedColumn<int> get accentIndex => $composableBuilder(
    column: $table.accentIndex,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get visitId =>
      $composableBuilder(column: $table.visitId, builder: (column) => column);

  GeneratedColumn<bool> get refillAlerted => $composableBuilder(
    column: $table.refillAlerted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$MedicationRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicationRowsTable,
          MedicationRow,
          $$MedicationRowsTableFilterComposer,
          $$MedicationRowsTableOrderingComposer,
          $$MedicationRowsTableAnnotationComposer,
          $$MedicationRowsTableCreateCompanionBuilder,
          $$MedicationRowsTableUpdateCompanionBuilder,
          (
            MedicationRow,
            BaseReferences<_$AppDatabase, $MedicationRowsTable, MedicationRow>,
          ),
          MedicationRow,
          PrefetchHooks Function()
        > {
  $$MedicationRowsTableTableManager(
    _$AppDatabase db,
    $MedicationRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicationRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicationRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicationRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> statusChangedAt = const Value.absent(),
                Value<String> scheduleType = const Value.absent(),
                Value<String> times = const Value.absent(),
                Value<int> intervalHours = const Value.absent(),
                Value<String> weekdays = const Value.absent(),
                Value<int?> pillsRemaining = const Value.absent(),
                Value<int> accentIndex = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int?> visitId = const Value.absent(),
                Value<bool> refillAlerted = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => MedicationRowsCompanion(
                id: id,
                name: name,
                startDate: startDate,
                endDate: endDate,
                status: status,
                statusChangedAt: statusChangedAt,
                scheduleType: scheduleType,
                times: times,
                intervalHours: intervalHours,
                weekdays: weekdays,
                pillsRemaining: pillsRemaining,
                accentIndex: accentIndex,
                notes: notes,
                visitId: visitId,
                refillAlerted: refillAlerted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required DateTime startDate,
                Value<DateTime?> endDate = const Value.absent(),
                required String status,
                Value<DateTime?> statusChangedAt = const Value.absent(),
                required String scheduleType,
                Value<String> times = const Value.absent(),
                Value<int> intervalHours = const Value.absent(),
                Value<String> weekdays = const Value.absent(),
                Value<int?> pillsRemaining = const Value.absent(),
                Value<int> accentIndex = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int?> visitId = const Value.absent(),
                Value<bool> refillAlerted = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => MedicationRowsCompanion.insert(
                id: id,
                name: name,
                startDate: startDate,
                endDate: endDate,
                status: status,
                statusChangedAt: statusChangedAt,
                scheduleType: scheduleType,
                times: times,
                intervalHours: intervalHours,
                weekdays: weekdays,
                pillsRemaining: pillsRemaining,
                accentIndex: accentIndex,
                notes: notes,
                visitId: visitId,
                refillAlerted: refillAlerted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MedicationRowsTable, MedicationRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MedicationRowsTable,
                    MedicationRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MedicationRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicationRowsTable,
      MedicationRow,
      $$MedicationRowsTableFilterComposer,
      $$MedicationRowsTableOrderingComposer,
      $$MedicationRowsTableAnnotationComposer,
      $$MedicationRowsTableCreateCompanionBuilder,
      $$MedicationRowsTableUpdateCompanionBuilder,
      (
        MedicationRow,
        BaseReferences<_$AppDatabase, $MedicationRowsTable, MedicationRow>,
      ),
      MedicationRow,
      PrefetchHooks Function()
    >;
typedef $$PhaseRowsTableCreateCompanionBuilder = PhaseRowsCompanion Function({
  Value<int> id,
  required int medicationId,
  required int position,
  required double dose,
  required String unit,
  Value<int?> durationDays,
});
typedef $$PhaseRowsTableUpdateCompanionBuilder = PhaseRowsCompanion Function({
  Value<int> id,
  Value<int> medicationId,
  Value<int> position,
  Value<double> dose,
  Value<String> unit,
  Value<int?> durationDays,
});

class $$PhaseRowsTableFilterComposer
    extends Composer<_$AppDatabase, $PhaseRowsTable> {
  $$PhaseRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationDays => $composableBuilder(
    column: $table.durationDays,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PhaseRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $PhaseRowsTable> {
  $$PhaseRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationDays => $composableBuilder(
    column: $table.durationDays,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PhaseRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PhaseRowsTable> {
  $$PhaseRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<double> get dose =>
      $composableBuilder(column: $table.dose, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<int> get durationDays => $composableBuilder(
    column: $table.durationDays,
    builder: (column) => column,
  );
}

class $$PhaseRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PhaseRowsTable,
          PhaseRow,
          $$PhaseRowsTableFilterComposer,
          $$PhaseRowsTableOrderingComposer,
          $$PhaseRowsTableAnnotationComposer,
          $$PhaseRowsTableCreateCompanionBuilder,
          $$PhaseRowsTableUpdateCompanionBuilder,
          (PhaseRow, BaseReferences<_$AppDatabase, $PhaseRowsTable, PhaseRow>),
          PhaseRow,
          PrefetchHooks Function()
        > {
  $$PhaseRowsTableTableManager(_$AppDatabase db, $PhaseRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PhaseRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PhaseRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PhaseRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> medicationId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<double> dose = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<int?> durationDays = const Value.absent(),
              }) => PhaseRowsCompanion(
                id: id,
                medicationId: medicationId,
                position: position,
                dose: dose,
                unit: unit,
                durationDays: durationDays,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int medicationId,
                required int position,
                required double dose,
                required String unit,
                Value<int?> durationDays = const Value.absent(),
              }) => PhaseRowsCompanion.insert(
                id: id,
                medicationId: medicationId,
                position: position,
                dose: dose,
                unit: unit,
                durationDays: durationDays,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PhaseRowsTable, PhaseRow>(table),
                  BaseReferences<_$AppDatabase, $PhaseRowsTable, PhaseRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PhaseRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PhaseRowsTable,
      PhaseRow,
      $$PhaseRowsTableFilterComposer,
      $$PhaseRowsTableOrderingComposer,
      $$PhaseRowsTableAnnotationComposer,
      $$PhaseRowsTableCreateCompanionBuilder,
      $$PhaseRowsTableUpdateCompanionBuilder,
      (PhaseRow, BaseReferences<_$AppDatabase, $PhaseRowsTable, PhaseRow>),
      PhaseRow,
      PrefetchHooks Function()
    >;
typedef $$DoseLogRowsTableCreateCompanionBuilder =
    DoseLogRowsCompanion Function({
      Value<int> id,
      required int medicationId,
      required DateTime scheduledAt,
      required String status,
      Value<DateTime?> takenAt,
      required double dose,
      required String unit,
      Value<int?> phaseIndex,
      Value<bool> stockDecremented,
    });
typedef $$DoseLogRowsTableUpdateCompanionBuilder =
    DoseLogRowsCompanion Function({
      Value<int> id,
      Value<int> medicationId,
      Value<DateTime> scheduledAt,
      Value<String> status,
      Value<DateTime?> takenAt,
      Value<double> dose,
      Value<String> unit,
      Value<int?> phaseIndex,
      Value<bool> stockDecremented,
    });

class $$DoseLogRowsTableFilterComposer
    extends Composer<_$AppDatabase, $DoseLogRowsTable> {
  $$DoseLogRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get phaseIndex => $composableBuilder(
    column: $table.phaseIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get stockDecremented => $composableBuilder(
    column: $table.stockDecremented,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DoseLogRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $DoseLogRowsTable> {
  $$DoseLogRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get phaseIndex => $composableBuilder(
    column: $table.phaseIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get stockDecremented => $composableBuilder(
    column: $table.stockDecremented,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DoseLogRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DoseLogRowsTable> {
  $$DoseLogRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<double> get dose =>
      $composableBuilder(column: $table.dose, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<int> get phaseIndex => $composableBuilder(
    column: $table.phaseIndex,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get stockDecremented => $composableBuilder(
    column: $table.stockDecremented,
    builder: (column) => column,
  );
}

class $$DoseLogRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DoseLogRowsTable,
          DoseLogRow,
          $$DoseLogRowsTableFilterComposer,
          $$DoseLogRowsTableOrderingComposer,
          $$DoseLogRowsTableAnnotationComposer,
          $$DoseLogRowsTableCreateCompanionBuilder,
          $$DoseLogRowsTableUpdateCompanionBuilder,
          (
            DoseLogRow,
            BaseReferences<_$AppDatabase, $DoseLogRowsTable, DoseLogRow>,
          ),
          DoseLogRow,
          PrefetchHooks Function()
        > {
  $$DoseLogRowsTableTableManager(_$AppDatabase db, $DoseLogRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DoseLogRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DoseLogRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DoseLogRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> medicationId = const Value.absent(),
                Value<DateTime> scheduledAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> takenAt = const Value.absent(),
                Value<double> dose = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<int?> phaseIndex = const Value.absent(),
                Value<bool> stockDecremented = const Value.absent(),
              }) => DoseLogRowsCompanion(
                id: id,
                medicationId: medicationId,
                scheduledAt: scheduledAt,
                status: status,
                takenAt: takenAt,
                dose: dose,
                unit: unit,
                phaseIndex: phaseIndex,
                stockDecremented: stockDecremented,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int medicationId,
                required DateTime scheduledAt,
                required String status,
                Value<DateTime?> takenAt = const Value.absent(),
                required double dose,
                required String unit,
                Value<int?> phaseIndex = const Value.absent(),
                Value<bool> stockDecremented = const Value.absent(),
              }) => DoseLogRowsCompanion.insert(
                id: id,
                medicationId: medicationId,
                scheduledAt: scheduledAt,
                status: status,
                takenAt: takenAt,
                dose: dose,
                unit: unit,
                phaseIndex: phaseIndex,
                stockDecremented: stockDecremented,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DoseLogRowsTable, DoseLogRow>(table),
                  BaseReferences<_$AppDatabase, $DoseLogRowsTable, DoseLogRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DoseLogRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DoseLogRowsTable,
      DoseLogRow,
      $$DoseLogRowsTableFilterComposer,
      $$DoseLogRowsTableOrderingComposer,
      $$DoseLogRowsTableAnnotationComposer,
      $$DoseLogRowsTableCreateCompanionBuilder,
      $$DoseLogRowsTableUpdateCompanionBuilder,
      (
        DoseLogRow,
        BaseReferences<_$AppDatabase, $DoseLogRowsTable, DoseLogRow>,
      ),
      DoseLogRow,
      PrefetchHooks Function()
    >;
typedef $$DoctorRowsTableCreateCompanionBuilder = DoctorRowsCompanion Function({
  Value<int> id,
  required String name,
  Value<String> specialty,
  Value<String> clinic,
  Value<String> phone,
  Value<String> address,
  Value<String> notes,
  required DateTime createdAt,
});
typedef $$DoctorRowsTableUpdateCompanionBuilder = DoctorRowsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> specialty,
  Value<String> clinic,
  Value<String> phone,
  Value<String> address,
  Value<String> notes,
  Value<DateTime> createdAt,
});

class $$DoctorRowsTableFilterComposer
    extends Composer<_$AppDatabase, $DoctorRowsTable> {
  $$DoctorRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get specialty => $composableBuilder(
    column: $table.specialty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clinic => $composableBuilder(
    column: $table.clinic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DoctorRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $DoctorRowsTable> {
  $$DoctorRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get specialty => $composableBuilder(
    column: $table.specialty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clinic => $composableBuilder(
    column: $table.clinic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DoctorRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DoctorRowsTable> {
  $$DoctorRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get specialty =>
      $composableBuilder(column: $table.specialty, builder: (column) => column);

  GeneratedColumn<String> get clinic =>
      $composableBuilder(column: $table.clinic, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$DoctorRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DoctorRowsTable,
          DoctorRow,
          $$DoctorRowsTableFilterComposer,
          $$DoctorRowsTableOrderingComposer,
          $$DoctorRowsTableAnnotationComposer,
          $$DoctorRowsTableCreateCompanionBuilder,
          $$DoctorRowsTableUpdateCompanionBuilder,
          (
            DoctorRow,
            BaseReferences<_$AppDatabase, $DoctorRowsTable, DoctorRow>,
          ),
          DoctorRow,
          PrefetchHooks Function()
        > {
  $$DoctorRowsTableTableManager(_$AppDatabase db, $DoctorRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DoctorRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DoctorRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DoctorRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> specialty = const Value.absent(),
                Value<String> clinic = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => DoctorRowsCompanion(
                id: id,
                name: name,
                specialty: specialty,
                clinic: clinic,
                phone: phone,
                address: address,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> specialty = const Value.absent(),
                Value<String> clinic = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> notes = const Value.absent(),
                required DateTime createdAt,
              }) => DoctorRowsCompanion.insert(
                id: id,
                name: name,
                specialty: specialty,
                clinic: clinic,
                phone: phone,
                address: address,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DoctorRowsTable, DoctorRow>(table),
                  BaseReferences<_$AppDatabase, $DoctorRowsTable, DoctorRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DoctorRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DoctorRowsTable,
      DoctorRow,
      $$DoctorRowsTableFilterComposer,
      $$DoctorRowsTableOrderingComposer,
      $$DoctorRowsTableAnnotationComposer,
      $$DoctorRowsTableCreateCompanionBuilder,
      $$DoctorRowsTableUpdateCompanionBuilder,
      (DoctorRow, BaseReferences<_$AppDatabase, $DoctorRowsTable, DoctorRow>),
      DoctorRow,
      PrefetchHooks Function()
    >;
typedef $$VisitRowsTableCreateCompanionBuilder = VisitRowsCompanion Function({
  Value<int> id,
  required int doctorId,
  required DateTime date,
  Value<String> reason,
  Value<String> notes,
  Value<DateTime?> nextVisitDate,
  required DateTime createdAt,
});
typedef $$VisitRowsTableUpdateCompanionBuilder = VisitRowsCompanion Function({
  Value<int> id,
  Value<int> doctorId,
  Value<DateTime> date,
  Value<String> reason,
  Value<String> notes,
  Value<DateTime?> nextVisitDate,
  Value<DateTime> createdAt,
});

class $$VisitRowsTableFilterComposer
    extends Composer<_$AppDatabase, $VisitRowsTable> {
  $$VisitRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get doctorId => $composableBuilder(
    column: $table.doctorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextVisitDate => $composableBuilder(
    column: $table.nextVisitDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VisitRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $VisitRowsTable> {
  $$VisitRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get doctorId => $composableBuilder(
    column: $table.doctorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextVisitDate => $composableBuilder(
    column: $table.nextVisitDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VisitRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VisitRowsTable> {
  $$VisitRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get doctorId =>
      $composableBuilder(column: $table.doctorId, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get nextVisitDate => $composableBuilder(
    column: $table.nextVisitDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$VisitRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VisitRowsTable,
          VisitRow,
          $$VisitRowsTableFilterComposer,
          $$VisitRowsTableOrderingComposer,
          $$VisitRowsTableAnnotationComposer,
          $$VisitRowsTableCreateCompanionBuilder,
          $$VisitRowsTableUpdateCompanionBuilder,
          (VisitRow, BaseReferences<_$AppDatabase, $VisitRowsTable, VisitRow>),
          VisitRow,
          PrefetchHooks Function()
        > {
  $$VisitRowsTableTableManager(_$AppDatabase db, $VisitRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VisitRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VisitRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VisitRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> doctorId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime?> nextVisitDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => VisitRowsCompanion(
                id: id,
                doctorId: doctorId,
                date: date,
                reason: reason,
                notes: notes,
                nextVisitDate: nextVisitDate,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int doctorId,
                required DateTime date,
                Value<String> reason = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime?> nextVisitDate = const Value.absent(),
                required DateTime createdAt,
              }) => VisitRowsCompanion.insert(
                id: id,
                doctorId: doctorId,
                date: date,
                reason: reason,
                notes: notes,
                nextVisitDate: nextVisitDate,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VisitRowsTable, VisitRow>(table),
                  BaseReferences<_$AppDatabase, $VisitRowsTable, VisitRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VisitRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VisitRowsTable,
      VisitRow,
      $$VisitRowsTableFilterComposer,
      $$VisitRowsTableOrderingComposer,
      $$VisitRowsTableAnnotationComposer,
      $$VisitRowsTableCreateCompanionBuilder,
      $$VisitRowsTableUpdateCompanionBuilder,
      (VisitRow, BaseReferences<_$AppDatabase, $VisitRowsTable, VisitRow>),
      VisitRow,
      PrefetchHooks Function()
    >;
typedef $$VisitPhotoRowsTableCreateCompanionBuilder =
    VisitPhotoRowsCompanion Function({
      Value<int> id,
      required int visitId,
      required String path,
      required int position,
    });
typedef $$VisitPhotoRowsTableUpdateCompanionBuilder =
    VisitPhotoRowsCompanion Function({
      Value<int> id,
      Value<int> visitId,
      Value<String> path,
      Value<int> position,
    });

class $$VisitPhotoRowsTableFilterComposer
    extends Composer<_$AppDatabase, $VisitPhotoRowsTable> {
  $$VisitPhotoRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get visitId => $composableBuilder(
    column: $table.visitId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VisitPhotoRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $VisitPhotoRowsTable> {
  $$VisitPhotoRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get visitId => $composableBuilder(
    column: $table.visitId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VisitPhotoRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VisitPhotoRowsTable> {
  $$VisitPhotoRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get visitId =>
      $composableBuilder(column: $table.visitId, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);
}

class $$VisitPhotoRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VisitPhotoRowsTable,
          VisitPhotoRow,
          $$VisitPhotoRowsTableFilterComposer,
          $$VisitPhotoRowsTableOrderingComposer,
          $$VisitPhotoRowsTableAnnotationComposer,
          $$VisitPhotoRowsTableCreateCompanionBuilder,
          $$VisitPhotoRowsTableUpdateCompanionBuilder,
          (
            VisitPhotoRow,
            BaseReferences<_$AppDatabase, $VisitPhotoRowsTable, VisitPhotoRow>,
          ),
          VisitPhotoRow,
          PrefetchHooks Function()
        > {
  $$VisitPhotoRowsTableTableManager(
    _$AppDatabase db,
    $VisitPhotoRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VisitPhotoRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VisitPhotoRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VisitPhotoRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> visitId = const Value.absent(),
                Value<String> path = const Value.absent(),
                Value<int> position = const Value.absent(),
              }) => VisitPhotoRowsCompanion(
                id: id,
                visitId: visitId,
                path: path,
                position: position,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int visitId,
                required String path,
                required int position,
              }) => VisitPhotoRowsCompanion.insert(
                id: id,
                visitId: visitId,
                path: path,
                position: position,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VisitPhotoRowsTable, VisitPhotoRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $VisitPhotoRowsTable,
                    VisitPhotoRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VisitPhotoRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VisitPhotoRowsTable,
      VisitPhotoRow,
      $$VisitPhotoRowsTableFilterComposer,
      $$VisitPhotoRowsTableOrderingComposer,
      $$VisitPhotoRowsTableAnnotationComposer,
      $$VisitPhotoRowsTableCreateCompanionBuilder,
      $$VisitPhotoRowsTableUpdateCompanionBuilder,
      (
        VisitPhotoRow,
        BaseReferences<_$AppDatabase, $VisitPhotoRowsTable, VisitPhotoRow>,
      ),
      VisitPhotoRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MedicationRowsTableTableManager get medicationRows =>
      $$MedicationRowsTableTableManager(_db, _db.medicationRows);
  $$PhaseRowsTableTableManager get phaseRows =>
      $$PhaseRowsTableTableManager(_db, _db.phaseRows);
  $$DoseLogRowsTableTableManager get doseLogRows =>
      $$DoseLogRowsTableTableManager(_db, _db.doseLogRows);
  $$DoctorRowsTableTableManager get doctorRows =>
      $$DoctorRowsTableTableManager(_db, _db.doctorRows);
  $$VisitRowsTableTableManager get visitRows =>
      $$VisitRowsTableTableManager(_db, _db.visitRows);
  $$VisitPhotoRowsTableTableManager get visitPhotoRows =>
      $$VisitPhotoRowsTableTableManager(_db, _db.visitPhotoRows);
}
