// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
mixin _$IncidentsDaoMixin on DatabaseAccessor<AppDatabase> {
  $IncidentsTableTable get incidentsTable => attachedDatabase.incidentsTable;
}
mixin _$ContactsDaoMixin on DatabaseAccessor<AppDatabase> {
  $ContactsTableTable get contactsTable => attachedDatabase.contactsTable;
}
mixin _$ServicesDaoMixin on DatabaseAccessor<AppDatabase> {
  $ServicesTableTable get servicesTable => attachedDatabase.servicesTable;
}

class $IncidentsTableTable extends IncidentsTable
    with TableInfo<$IncidentsTableTable, IncidentsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IncidentsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _mlConfidenceMeta =
      const VerificationMeta('mlConfidence');
  @override
  late final GeneratedColumn<double> mlConfidence = GeneratedColumn<double>(
      'ml_confidence', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _locationJsonMeta =
      const VerificationMeta('locationJson');
  @override
  late final GeneratedColumn<String> locationJson = GeneratedColumn<String>(
      'location_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _outcomeMeta =
      const VerificationMeta('outcome');
  @override
  late final GeneratedColumn<String> outcome = GeneratedColumn<String>(
      'outcome', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _timestampMeta =
      const VerificationMeta('timestamp');
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
      'timestamp', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _audioPathMeta =
      const VerificationMeta('audioPath');
  @override
  late final GeneratedColumn<String> audioPath = GeneratedColumn<String>(
      'audio_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _contactsNotifiedMeta =
      const VerificationMeta('contactsNotified');
  @override
  late final GeneratedColumn<String> contactsNotified = GeneratedColumn<String>(
      'contacts_notified', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        type,
        mlConfidence,
        locationJson,
        outcome,
        timestamp,
        audioPath,
        contactsNotified
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'incidents_table';
  @override
  VerificationContext validateIntegrity(Insertable<IncidentsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('ml_confidence')) {
      context.handle(
          _mlConfidenceMeta,
          mlConfidence.isAcceptableOrUnknown(
              data['ml_confidence']!, _mlConfidenceMeta));
    }
    if (data.containsKey('location_json')) {
      context.handle(
          _locationJsonMeta,
          locationJson.isAcceptableOrUnknown(
              data['location_json']!, _locationJsonMeta));
    }
    if (data.containsKey('outcome')) {
      context.handle(_outcomeMeta,
          outcome.isAcceptableOrUnknown(data['outcome']!, _outcomeMeta));
    } else if (isInserting) {
      context.missing(_outcomeMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(_timestampMeta,
          timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta));
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('audio_path')) {
      context.handle(_audioPathMeta,
          audioPath.isAcceptableOrUnknown(data['audio_path']!, _audioPathMeta));
    }
    if (data.containsKey('contacts_notified')) {
      context.handle(
          _contactsNotifiedMeta,
          contactsNotified.isAcceptableOrUnknown(
              data['contacts_notified']!, _contactsNotifiedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IncidentsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IncidentsTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      mlConfidence: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}ml_confidence']),
      locationJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}location_json']),
      outcome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}outcome'])!,
      timestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}timestamp'])!,
      audioPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}audio_path']),
      contactsNotified: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}contacts_notified']),
    );
  }

  @override
  $IncidentsTableTable createAlias(String alias) {
    return $IncidentsTableTable(attachedDatabase, alias);
  }
}

class IncidentsTableData extends DataClass
    implements Insertable<IncidentsTableData> {
  final int id;
  final String type;
  final double? mlConfidence;
  final String? locationJson;
  final String outcome;
  final DateTime timestamp;
  final String? audioPath;
  final String? contactsNotified;
  const IncidentsTableData(
      {required this.id,
      required this.type,
      this.mlConfidence,
      this.locationJson,
      required this.outcome,
      required this.timestamp,
      this.audioPath,
      this.contactsNotified});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || mlConfidence != null) {
      map['ml_confidence'] = Variable<double>(mlConfidence);
    }
    if (!nullToAbsent || locationJson != null) {
      map['location_json'] = Variable<String>(locationJson);
    }
    map['outcome'] = Variable<String>(outcome);
    map['timestamp'] = Variable<DateTime>(timestamp);
    if (!nullToAbsent || audioPath != null) {
      map['audio_path'] = Variable<String>(audioPath);
    }
    if (!nullToAbsent || contactsNotified != null) {
      map['contacts_notified'] = Variable<String>(contactsNotified);
    }
    return map;
  }

  IncidentsTableCompanion toCompanion(bool nullToAbsent) {
    return IncidentsTableCompanion(
      id: Value(id),
      type: Value(type),
      mlConfidence: mlConfidence == null && nullToAbsent
          ? const Value.absent()
          : Value(mlConfidence),
      locationJson: locationJson == null && nullToAbsent
          ? const Value.absent()
          : Value(locationJson),
      outcome: Value(outcome),
      timestamp: Value(timestamp),
      audioPath: audioPath == null && nullToAbsent
          ? const Value.absent()
          : Value(audioPath),
      contactsNotified: contactsNotified == null && nullToAbsent
          ? const Value.absent()
          : Value(contactsNotified),
    );
  }

  factory IncidentsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IncidentsTableData(
      id: serializer.fromJson<int>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      mlConfidence: serializer.fromJson<double?>(json['mlConfidence']),
      locationJson: serializer.fromJson<String?>(json['locationJson']),
      outcome: serializer.fromJson<String>(json['outcome']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      audioPath: serializer.fromJson<String?>(json['audioPath']),
      contactsNotified: serializer.fromJson<String?>(json['contactsNotified']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'type': serializer.toJson<String>(type),
      'mlConfidence': serializer.toJson<double?>(mlConfidence),
      'locationJson': serializer.toJson<String?>(locationJson),
      'outcome': serializer.toJson<String>(outcome),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'audioPath': serializer.toJson<String?>(audioPath),
      'contactsNotified': serializer.toJson<String?>(contactsNotified),
    };
  }

  IncidentsTableData copyWith(
          {int? id,
          String? type,
          Value<double?> mlConfidence = const Value.absent(),
          Value<String?> locationJson = const Value.absent(),
          String? outcome,
          DateTime? timestamp,
          Value<String?> audioPath = const Value.absent(),
          Value<String?> contactsNotified = const Value.absent()}) =>
      IncidentsTableData(
        id: id ?? this.id,
        type: type ?? this.type,
        mlConfidence:
            mlConfidence.present ? mlConfidence.value : this.mlConfidence,
        locationJson:
            locationJson.present ? locationJson.value : this.locationJson,
        outcome: outcome ?? this.outcome,
        timestamp: timestamp ?? this.timestamp,
        audioPath: audioPath.present ? audioPath.value : this.audioPath,
        contactsNotified: contactsNotified.present
            ? contactsNotified.value
            : this.contactsNotified,
      );
  IncidentsTableData copyWithCompanion(IncidentsTableCompanion data) {
    return IncidentsTableData(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      mlConfidence: data.mlConfidence.present
          ? data.mlConfidence.value
          : this.mlConfidence,
      locationJson: data.locationJson.present
          ? data.locationJson.value
          : this.locationJson,
      outcome: data.outcome.present ? data.outcome.value : this.outcome,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      audioPath: data.audioPath.present ? data.audioPath.value : this.audioPath,
      contactsNotified: data.contactsNotified.present
          ? data.contactsNotified.value
          : this.contactsNotified,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IncidentsTableData(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('mlConfidence: $mlConfidence, ')
          ..write('locationJson: $locationJson, ')
          ..write('outcome: $outcome, ')
          ..write('timestamp: $timestamp, ')
          ..write('audioPath: $audioPath, ')
          ..write('contactsNotified: $contactsNotified')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, type, mlConfidence, locationJson, outcome,
      timestamp, audioPath, contactsNotified);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IncidentsTableData &&
          other.id == this.id &&
          other.type == this.type &&
          other.mlConfidence == this.mlConfidence &&
          other.locationJson == this.locationJson &&
          other.outcome == this.outcome &&
          other.timestamp == this.timestamp &&
          other.audioPath == this.audioPath &&
          other.contactsNotified == this.contactsNotified);
}

class IncidentsTableCompanion extends UpdateCompanion<IncidentsTableData> {
  final Value<int> id;
  final Value<String> type;
  final Value<double?> mlConfidence;
  final Value<String?> locationJson;
  final Value<String> outcome;
  final Value<DateTime> timestamp;
  final Value<String?> audioPath;
  final Value<String?> contactsNotified;
  const IncidentsTableCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.mlConfidence = const Value.absent(),
    this.locationJson = const Value.absent(),
    this.outcome = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.audioPath = const Value.absent(),
    this.contactsNotified = const Value.absent(),
  });
  IncidentsTableCompanion.insert({
    this.id = const Value.absent(),
    required String type,
    this.mlConfidence = const Value.absent(),
    this.locationJson = const Value.absent(),
    required String outcome,
    required DateTime timestamp,
    this.audioPath = const Value.absent(),
    this.contactsNotified = const Value.absent(),
  })  : type = Value(type),
        outcome = Value(outcome),
        timestamp = Value(timestamp);
  static Insertable<IncidentsTableData> custom({
    Expression<int>? id,
    Expression<String>? type,
    Expression<double>? mlConfidence,
    Expression<String>? locationJson,
    Expression<String>? outcome,
    Expression<DateTime>? timestamp,
    Expression<String>? audioPath,
    Expression<String>? contactsNotified,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (mlConfidence != null) 'ml_confidence': mlConfidence,
      if (locationJson != null) 'location_json': locationJson,
      if (outcome != null) 'outcome': outcome,
      if (timestamp != null) 'timestamp': timestamp,
      if (audioPath != null) 'audio_path': audioPath,
      if (contactsNotified != null) 'contacts_notified': contactsNotified,
    });
  }

  IncidentsTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? type,
      Value<double?>? mlConfidence,
      Value<String?>? locationJson,
      Value<String>? outcome,
      Value<DateTime>? timestamp,
      Value<String?>? audioPath,
      Value<String?>? contactsNotified}) {
    return IncidentsTableCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      mlConfidence: mlConfidence ?? this.mlConfidence,
      locationJson: locationJson ?? this.locationJson,
      outcome: outcome ?? this.outcome,
      timestamp: timestamp ?? this.timestamp,
      audioPath: audioPath ?? this.audioPath,
      contactsNotified: contactsNotified ?? this.contactsNotified,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (mlConfidence.present) {
      map['ml_confidence'] = Variable<double>(mlConfidence.value);
    }
    if (locationJson.present) {
      map['location_json'] = Variable<String>(locationJson.value);
    }
    if (outcome.present) {
      map['outcome'] = Variable<String>(outcome.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (audioPath.present) {
      map['audio_path'] = Variable<String>(audioPath.value);
    }
    if (contactsNotified.present) {
      map['contacts_notified'] = Variable<String>(contactsNotified.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IncidentsTableCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('mlConfidence: $mlConfidence, ')
          ..write('locationJson: $locationJson, ')
          ..write('outcome: $outcome, ')
          ..write('timestamp: $timestamp, ')
          ..write('audioPath: $audioPath, ')
          ..write('contactsNotified: $contactsNotified')
          ..write(')'))
        .toString();
  }
}

class $ContactsTableTable extends ContactsTable
    with TableInfo<$ContactsTableTable, ContactsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContactsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
      'phone', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name, phone];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contacts_table';
  @override
  VerificationContext validateIntegrity(Insertable<ContactsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
          _phoneMeta, phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta));
    } else if (isInserting) {
      context.missing(_phoneMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ContactsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContactsTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      phone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone'])!,
    );
  }

  @override
  $ContactsTableTable createAlias(String alias) {
    return $ContactsTableTable(attachedDatabase, alias);
  }
}

class ContactsTableData extends DataClass
    implements Insertable<ContactsTableData> {
  final int id;
  final String name;
  final String phone;
  const ContactsTableData(
      {required this.id, required this.name, required this.phone});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['phone'] = Variable<String>(phone);
    return map;
  }

  ContactsTableCompanion toCompanion(bool nullToAbsent) {
    return ContactsTableCompanion(
      id: Value(id),
      name: Value(name),
      phone: Value(phone),
    );
  }

  factory ContactsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContactsTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      phone: serializer.fromJson<String>(json['phone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'phone': serializer.toJson<String>(phone),
    };
  }

  ContactsTableData copyWith({int? id, String? name, String? phone}) =>
      ContactsTableData(
        id: id ?? this.id,
        name: name ?? this.name,
        phone: phone ?? this.phone,
      );
  ContactsTableData copyWithCompanion(ContactsTableCompanion data) {
    return ContactsTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      phone: data.phone.present ? data.phone.value : this.phone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContactsTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phone: $phone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, phone);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContactsTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.phone == this.phone);
}

class ContactsTableCompanion extends UpdateCompanion<ContactsTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> phone;
  const ContactsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.phone = const Value.absent(),
  });
  ContactsTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String phone,
  })  : name = Value(name),
        phone = Value(phone);
  static Insertable<ContactsTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? phone,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (phone != null) 'phone': phone,
    });
  }

  ContactsTableCompanion copyWith(
      {Value<int>? id, Value<String>? name, Value<String>? phone}) {
    return ContactsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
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
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContactsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phone: $phone')
          ..write(')'))
        .toString();
  }
}

class $ServicesTableTable extends ServicesTable
    with TableInfo<$ServicesTableTable, ServicesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServicesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
      'lat', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _lngMeta = const VerificationMeta('lng');
  @override
  late final GeneratedColumn<double> lng = GeneratedColumn<double>(
      'lng', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
      'phone', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _hoursMeta = const VerificationMeta('hours');
  @override
  late final GeneratedColumn<String> hours = GeneratedColumn<String>(
      'hours', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cachedAtMeta =
      const VerificationMeta('cachedAt');
  @override
  late final GeneratedColumn<DateTime> cachedAt = GeneratedColumn<DateTime>(
      'cached_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, category, name, lat, lng, address, phone, hours, cachedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'services_table';
  @override
  VerificationContext validateIntegrity(Insertable<ServicesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('lat')) {
      context.handle(
          _latMeta, lat.isAcceptableOrUnknown(data['lat']!, _latMeta));
    } else if (isInserting) {
      context.missing(_latMeta);
    }
    if (data.containsKey('lng')) {
      context.handle(
          _lngMeta, lng.isAcceptableOrUnknown(data['lng']!, _lngMeta));
    } else if (isInserting) {
      context.missing(_lngMeta);
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    }
    if (data.containsKey('phone')) {
      context.handle(
          _phoneMeta, phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta));
    }
    if (data.containsKey('hours')) {
      context.handle(
          _hoursMeta, hours.isAcceptableOrUnknown(data['hours']!, _hoursMeta));
    }
    if (data.containsKey('cached_at')) {
      context.handle(_cachedAtMeta,
          cachedAt.isAcceptableOrUnknown(data['cached_at']!, _cachedAtMeta));
    } else if (isInserting) {
      context.missing(_cachedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServicesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServicesTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      lat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}lat'])!,
      lng: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}lng'])!,
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address']),
      phone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone']),
      hours: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}hours']),
      cachedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}cached_at'])!,
    );
  }

  @override
  $ServicesTableTable createAlias(String alias) {
    return $ServicesTableTable(attachedDatabase, alias);
  }
}

class ServicesTableData extends DataClass
    implements Insertable<ServicesTableData> {
  final int id;
  final String category;
  final String name;
  final double lat;
  final double lng;
  final String? address;
  final String? phone;
  final String? hours;
  final DateTime cachedAt;
  const ServicesTableData(
      {required this.id,
      required this.category,
      required this.name,
      required this.lat,
      required this.lng,
      this.address,
      this.phone,
      this.hours,
      required this.cachedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['category'] = Variable<String>(category);
    map['name'] = Variable<String>(name);
    map['lat'] = Variable<double>(lat);
    map['lng'] = Variable<double>(lng);
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || hours != null) {
      map['hours'] = Variable<String>(hours);
    }
    map['cached_at'] = Variable<DateTime>(cachedAt);
    return map;
  }

  ServicesTableCompanion toCompanion(bool nullToAbsent) {
    return ServicesTableCompanion(
      id: Value(id),
      category: Value(category),
      name: Value(name),
      lat: Value(lat),
      lng: Value(lng),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      phone:
          phone == null && nullToAbsent ? const Value.absent() : Value(phone),
      hours:
          hours == null && nullToAbsent ? const Value.absent() : Value(hours),
      cachedAt: Value(cachedAt),
    );
  }

  factory ServicesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServicesTableData(
      id: serializer.fromJson<int>(json['id']),
      category: serializer.fromJson<String>(json['category']),
      name: serializer.fromJson<String>(json['name']),
      lat: serializer.fromJson<double>(json['lat']),
      lng: serializer.fromJson<double>(json['lng']),
      address: serializer.fromJson<String?>(json['address']),
      phone: serializer.fromJson<String?>(json['phone']),
      hours: serializer.fromJson<String?>(json['hours']),
      cachedAt: serializer.fromJson<DateTime>(json['cachedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'category': serializer.toJson<String>(category),
      'name': serializer.toJson<String>(name),
      'lat': serializer.toJson<double>(lat),
      'lng': serializer.toJson<double>(lng),
      'address': serializer.toJson<String?>(address),
      'phone': serializer.toJson<String?>(phone),
      'hours': serializer.toJson<String?>(hours),
      'cachedAt': serializer.toJson<DateTime>(cachedAt),
    };
  }

  ServicesTableData copyWith(
          {int? id,
          String? category,
          String? name,
          double? lat,
          double? lng,
          Value<String?> address = const Value.absent(),
          Value<String?> phone = const Value.absent(),
          Value<String?> hours = const Value.absent(),
          DateTime? cachedAt}) =>
      ServicesTableData(
        id: id ?? this.id,
        category: category ?? this.category,
        name: name ?? this.name,
        lat: lat ?? this.lat,
        lng: lng ?? this.lng,
        address: address.present ? address.value : this.address,
        phone: phone.present ? phone.value : this.phone,
        hours: hours.present ? hours.value : this.hours,
        cachedAt: cachedAt ?? this.cachedAt,
      );
  ServicesTableData copyWithCompanion(ServicesTableCompanion data) {
    return ServicesTableData(
      id: data.id.present ? data.id.value : this.id,
      category: data.category.present ? data.category.value : this.category,
      name: data.name.present ? data.name.value : this.name,
      lat: data.lat.present ? data.lat.value : this.lat,
      lng: data.lng.present ? data.lng.value : this.lng,
      address: data.address.present ? data.address.value : this.address,
      phone: data.phone.present ? data.phone.value : this.phone,
      hours: data.hours.present ? data.hours.value : this.hours,
      cachedAt: data.cachedAt.present ? data.cachedAt.value : this.cachedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServicesTableData(')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('name: $name, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('address: $address, ')
          ..write('phone: $phone, ')
          ..write('hours: $hours, ')
          ..write('cachedAt: $cachedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, category, name, lat, lng, address, phone, hours, cachedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServicesTableData &&
          other.id == this.id &&
          other.category == this.category &&
          other.name == this.name &&
          other.lat == this.lat &&
          other.lng == this.lng &&
          other.address == this.address &&
          other.phone == this.phone &&
          other.hours == this.hours &&
          other.cachedAt == this.cachedAt);
}

class ServicesTableCompanion extends UpdateCompanion<ServicesTableData> {
  final Value<int> id;
  final Value<String> category;
  final Value<String> name;
  final Value<double> lat;
  final Value<double> lng;
  final Value<String?> address;
  final Value<String?> phone;
  final Value<String?> hours;
  final Value<DateTime> cachedAt;
  const ServicesTableCompanion({
    this.id = const Value.absent(),
    this.category = const Value.absent(),
    this.name = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.address = const Value.absent(),
    this.phone = const Value.absent(),
    this.hours = const Value.absent(),
    this.cachedAt = const Value.absent(),
  });
  ServicesTableCompanion.insert({
    this.id = const Value.absent(),
    required String category,
    required String name,
    required double lat,
    required double lng,
    this.address = const Value.absent(),
    this.phone = const Value.absent(),
    this.hours = const Value.absent(),
    required DateTime cachedAt,
  })  : category = Value(category),
        name = Value(name),
        lat = Value(lat),
        lng = Value(lng),
        cachedAt = Value(cachedAt);
  static Insertable<ServicesTableData> custom({
    Expression<int>? id,
    Expression<String>? category,
    Expression<String>? name,
    Expression<double>? lat,
    Expression<double>? lng,
    Expression<String>? address,
    Expression<String>? phone,
    Expression<String>? hours,
    Expression<DateTime>? cachedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (category != null) 'category': category,
      if (name != null) 'name': name,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      if (address != null) 'address': address,
      if (phone != null) 'phone': phone,
      if (hours != null) 'hours': hours,
      if (cachedAt != null) 'cached_at': cachedAt,
    });
  }

  ServicesTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? category,
      Value<String>? name,
      Value<double>? lat,
      Value<double>? lng,
      Value<String?>? address,
      Value<String?>? phone,
      Value<String?>? hours,
      Value<DateTime>? cachedAt}) {
    return ServicesTableCompanion(
      id: id ?? this.id,
      category: category ?? this.category,
      name: name ?? this.name,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      hours: hours ?? this.hours,
      cachedAt: cachedAt ?? this.cachedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lng.present) {
      map['lng'] = Variable<double>(lng.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (hours.present) {
      map['hours'] = Variable<String>(hours.value);
    }
    if (cachedAt.present) {
      map['cached_at'] = Variable<DateTime>(cachedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServicesTableCompanion(')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('name: $name, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('address: $address, ')
          ..write('phone: $phone, ')
          ..write('hours: $hours, ')
          ..write('cachedAt: $cachedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $IncidentsTableTable incidentsTable = $IncidentsTableTable(this);
  late final $ContactsTableTable contactsTable = $ContactsTableTable(this);
  late final $ServicesTableTable servicesTable = $ServicesTableTable(this);
  late final IncidentsDao incidentsDao = IncidentsDao(this as AppDatabase);
  late final ContactsDao contactsDao = ContactsDao(this as AppDatabase);
  late final ServicesDao servicesDao = ServicesDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [incidentsTable, contactsTable, servicesTable];
}

typedef $$IncidentsTableTableCreateCompanionBuilder = IncidentsTableCompanion
    Function({
  Value<int> id,
  required String type,
  Value<double?> mlConfidence,
  Value<String?> locationJson,
  required String outcome,
  required DateTime timestamp,
  Value<String?> audioPath,
  Value<String?> contactsNotified,
});
typedef $$IncidentsTableTableUpdateCompanionBuilder = IncidentsTableCompanion
    Function({
  Value<int> id,
  Value<String> type,
  Value<double?> mlConfidence,
  Value<String?> locationJson,
  Value<String> outcome,
  Value<DateTime> timestamp,
  Value<String?> audioPath,
  Value<String?> contactsNotified,
});

class $$IncidentsTableTableFilterComposer
    extends Composer<_$AppDatabase, $IncidentsTableTable> {
  $$IncidentsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get mlConfidence => $composableBuilder(
      column: $table.mlConfidence, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get locationJson => $composableBuilder(
      column: $table.locationJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get outcome => $composableBuilder(
      column: $table.outcome, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get audioPath => $composableBuilder(
      column: $table.audioPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contactsNotified => $composableBuilder(
      column: $table.contactsNotified,
      builder: (column) => ColumnFilters(column));
}

class $$IncidentsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $IncidentsTableTable> {
  $$IncidentsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get mlConfidence => $composableBuilder(
      column: $table.mlConfidence,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get locationJson => $composableBuilder(
      column: $table.locationJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get outcome => $composableBuilder(
      column: $table.outcome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get audioPath => $composableBuilder(
      column: $table.audioPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contactsNotified => $composableBuilder(
      column: $table.contactsNotified,
      builder: (column) => ColumnOrderings(column));
}

class $$IncidentsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $IncidentsTableTable> {
  $$IncidentsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<double> get mlConfidence => $composableBuilder(
      column: $table.mlConfidence, builder: (column) => column);

  GeneratedColumn<String> get locationJson => $composableBuilder(
      column: $table.locationJson, builder: (column) => column);

  GeneratedColumn<String> get outcome =>
      $composableBuilder(column: $table.outcome, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get audioPath =>
      $composableBuilder(column: $table.audioPath, builder: (column) => column);

  GeneratedColumn<String> get contactsNotified => $composableBuilder(
      column: $table.contactsNotified, builder: (column) => column);
}

class $$IncidentsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $IncidentsTableTable,
    IncidentsTableData,
    $$IncidentsTableTableFilterComposer,
    $$IncidentsTableTableOrderingComposer,
    $$IncidentsTableTableAnnotationComposer,
    $$IncidentsTableTableCreateCompanionBuilder,
    $$IncidentsTableTableUpdateCompanionBuilder,
    (
      IncidentsTableData,
      BaseReferences<_$AppDatabase, $IncidentsTableTable, IncidentsTableData>
    ),
    IncidentsTableData,
    PrefetchHooks Function()> {
  $$IncidentsTableTableTableManager(
      _$AppDatabase db, $IncidentsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IncidentsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IncidentsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IncidentsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<double?> mlConfidence = const Value.absent(),
            Value<String?> locationJson = const Value.absent(),
            Value<String> outcome = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            Value<String?> audioPath = const Value.absent(),
            Value<String?> contactsNotified = const Value.absent(),
          }) =>
              IncidentsTableCompanion(
            id: id,
            type: type,
            mlConfidence: mlConfidence,
            locationJson: locationJson,
            outcome: outcome,
            timestamp: timestamp,
            audioPath: audioPath,
            contactsNotified: contactsNotified,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String type,
            Value<double?> mlConfidence = const Value.absent(),
            Value<String?> locationJson = const Value.absent(),
            required String outcome,
            required DateTime timestamp,
            Value<String?> audioPath = const Value.absent(),
            Value<String?> contactsNotified = const Value.absent(),
          }) =>
              IncidentsTableCompanion.insert(
            id: id,
            type: type,
            mlConfidence: mlConfidence,
            locationJson: locationJson,
            outcome: outcome,
            timestamp: timestamp,
            audioPath: audioPath,
            contactsNotified: contactsNotified,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$IncidentsTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $IncidentsTableTable,
    IncidentsTableData,
    $$IncidentsTableTableFilterComposer,
    $$IncidentsTableTableOrderingComposer,
    $$IncidentsTableTableAnnotationComposer,
    $$IncidentsTableTableCreateCompanionBuilder,
    $$IncidentsTableTableUpdateCompanionBuilder,
    (
      IncidentsTableData,
      BaseReferences<_$AppDatabase, $IncidentsTableTable, IncidentsTableData>
    ),
    IncidentsTableData,
    PrefetchHooks Function()>;
typedef $$ContactsTableTableCreateCompanionBuilder = ContactsTableCompanion
    Function({
  Value<int> id,
  required String name,
  required String phone,
});
typedef $$ContactsTableTableUpdateCompanionBuilder = ContactsTableCompanion
    Function({
  Value<int> id,
  Value<String> name,
  Value<String> phone,
});

class $$ContactsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ContactsTableTable> {
  $$ContactsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnFilters(column));
}

class $$ContactsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ContactsTableTable> {
  $$ContactsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnOrderings(column));
}

class $$ContactsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContactsTableTable> {
  $$ContactsTableTableAnnotationComposer({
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

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);
}

class $$ContactsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ContactsTableTable,
    ContactsTableData,
    $$ContactsTableTableFilterComposer,
    $$ContactsTableTableOrderingComposer,
    $$ContactsTableTableAnnotationComposer,
    $$ContactsTableTableCreateCompanionBuilder,
    $$ContactsTableTableUpdateCompanionBuilder,
    (
      ContactsTableData,
      BaseReferences<_$AppDatabase, $ContactsTableTable, ContactsTableData>
    ),
    ContactsTableData,
    PrefetchHooks Function()> {
  $$ContactsTableTableTableManager(_$AppDatabase db, $ContactsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContactsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContactsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContactsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> phone = const Value.absent(),
          }) =>
              ContactsTableCompanion(
            id: id,
            name: name,
            phone: phone,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String phone,
          }) =>
              ContactsTableCompanion.insert(
            id: id,
            name: name,
            phone: phone,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ContactsTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ContactsTableTable,
    ContactsTableData,
    $$ContactsTableTableFilterComposer,
    $$ContactsTableTableOrderingComposer,
    $$ContactsTableTableAnnotationComposer,
    $$ContactsTableTableCreateCompanionBuilder,
    $$ContactsTableTableUpdateCompanionBuilder,
    (
      ContactsTableData,
      BaseReferences<_$AppDatabase, $ContactsTableTable, ContactsTableData>
    ),
    ContactsTableData,
    PrefetchHooks Function()>;
typedef $$ServicesTableTableCreateCompanionBuilder = ServicesTableCompanion
    Function({
  Value<int> id,
  required String category,
  required String name,
  required double lat,
  required double lng,
  Value<String?> address,
  Value<String?> phone,
  Value<String?> hours,
  required DateTime cachedAt,
});
typedef $$ServicesTableTableUpdateCompanionBuilder = ServicesTableCompanion
    Function({
  Value<int> id,
  Value<String> category,
  Value<String> name,
  Value<double> lat,
  Value<double> lng,
  Value<String?> address,
  Value<String?> phone,
  Value<String?> hours,
  Value<DateTime> cachedAt,
});

class $$ServicesTableTableFilterComposer
    extends Composer<_$AppDatabase, $ServicesTableTable> {
  $$ServicesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get lat => $composableBuilder(
      column: $table.lat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get lng => $composableBuilder(
      column: $table.lng, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get hours => $composableBuilder(
      column: $table.hours, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get cachedAt => $composableBuilder(
      column: $table.cachedAt, builder: (column) => ColumnFilters(column));
}

class $$ServicesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ServicesTableTable> {
  $$ServicesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get lat => $composableBuilder(
      column: $table.lat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get lng => $composableBuilder(
      column: $table.lng, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get hours => $composableBuilder(
      column: $table.hours, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get cachedAt => $composableBuilder(
      column: $table.cachedAt, builder: (column) => ColumnOrderings(column));
}

class $$ServicesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServicesTableTable> {
  $$ServicesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lng =>
      $composableBuilder(column: $table.lng, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get hours =>
      $composableBuilder(column: $table.hours, builder: (column) => column);

  GeneratedColumn<DateTime> get cachedAt =>
      $composableBuilder(column: $table.cachedAt, builder: (column) => column);
}

class $$ServicesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ServicesTableTable,
    ServicesTableData,
    $$ServicesTableTableFilterComposer,
    $$ServicesTableTableOrderingComposer,
    $$ServicesTableTableAnnotationComposer,
    $$ServicesTableTableCreateCompanionBuilder,
    $$ServicesTableTableUpdateCompanionBuilder,
    (
      ServicesTableData,
      BaseReferences<_$AppDatabase, $ServicesTableTable, ServicesTableData>
    ),
    ServicesTableData,
    PrefetchHooks Function()> {
  $$ServicesTableTableTableManager(_$AppDatabase db, $ServicesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServicesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServicesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServicesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<double> lat = const Value.absent(),
            Value<double> lng = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String?> phone = const Value.absent(),
            Value<String?> hours = const Value.absent(),
            Value<DateTime> cachedAt = const Value.absent(),
          }) =>
              ServicesTableCompanion(
            id: id,
            category: category,
            name: name,
            lat: lat,
            lng: lng,
            address: address,
            phone: phone,
            hours: hours,
            cachedAt: cachedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String category,
            required String name,
            required double lat,
            required double lng,
            Value<String?> address = const Value.absent(),
            Value<String?> phone = const Value.absent(),
            Value<String?> hours = const Value.absent(),
            required DateTime cachedAt,
          }) =>
              ServicesTableCompanion.insert(
            id: id,
            category: category,
            name: name,
            lat: lat,
            lng: lng,
            address: address,
            phone: phone,
            hours: hours,
            cachedAt: cachedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ServicesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ServicesTableTable,
    ServicesTableData,
    $$ServicesTableTableFilterComposer,
    $$ServicesTableTableOrderingComposer,
    $$ServicesTableTableAnnotationComposer,
    $$ServicesTableTableCreateCompanionBuilder,
    $$ServicesTableTableUpdateCompanionBuilder,
    (
      ServicesTableData,
      BaseReferences<_$AppDatabase, $ServicesTableTable, ServicesTableData>
    ),
    ServicesTableData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$IncidentsTableTableTableManager get incidentsTable =>
      $$IncidentsTableTableTableManager(_db, _db.incidentsTable);
  $$ContactsTableTableTableManager get contactsTable =>
      $$ContactsTableTableTableManager(_db, _db.contactsTable);
  $$ServicesTableTableTableManager get servicesTable =>
      $$ServicesTableTableTableManager(_db, _db.servicesTable);
}
