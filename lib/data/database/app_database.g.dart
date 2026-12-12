part of 'app_database.dart';

class $FeedbackRecordsTable extends FeedbackRecords
    with TableInfo<$FeedbackRecordsTable, FeedbackRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeedbackRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _ownerUidMeta = const VerificationMeta(
    'ownerUid',
  );
  @override
  late final GeneratedColumn<String> ownerUid = GeneratedColumn<String>(
    'owner_uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ownerNameMeta = const VerificationMeta(
    'ownerName',
  );
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
    'owner_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ownerEmailMeta = const VerificationMeta(
    'ownerEmail',
  );
  @override
  late final GeneratedColumn<String> ownerEmail = GeneratedColumn<String>(
    'owner_email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userNameMeta = const VerificationMeta(
    'userName',
  );
  @override
  late final GeneratedColumn<String> userName = GeneratedColumn<String>(
    'user_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userEmailMeta = const VerificationMeta(
    'userEmail',
  );
  @override
  late final GeneratedColumn<String> userEmail = GeneratedColumn<String>(
    'user_email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userContactMeta = const VerificationMeta(
    'userContact',
  );
  @override
  late final GeneratedColumn<String> userContact = GeneratedColumn<String>(
    'user_contact',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bugTitleMeta = const VerificationMeta(
    'bugTitle',
  );
  @override
  late final GeneratedColumn<String> bugTitle = GeneratedColumn<String>(
    'bug_title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bugCategoryMeta = const VerificationMeta(
    'bugCategory',
  );
  @override
  late final GeneratedColumn<String> bugCategory = GeneratedColumn<String>(
    'bug_category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceInfoMeta = const VerificationMeta(
    'deviceInfo',
  );
  @override
  late final GeneratedColumn<String> deviceInfo = GeneratedColumn<String>(
    'device_info',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mediaLinksMeta = const VerificationMeta(
    'mediaLinks',
  );
  @override
  late final GeneratedColumn<String> mediaLinks = GeneratedColumn<String>(
    'media_links',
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
    ownerUid,
    ownerName,
    ownerEmail,
    userName,
    userEmail,
    userContact,
    bugTitle,
    bugCategory,
    description,
    deviceInfo,
    mediaLinks,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'feedback_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeedbackRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('owner_uid')) {
      context.handle(
        _ownerUidMeta,
        ownerUid.isAcceptableOrUnknown(data['owner_uid']!, _ownerUidMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerUidMeta);
    }
    if (data.containsKey('owner_name')) {
      context.handle(
        _ownerNameMeta,
        ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerNameMeta);
    }
    if (data.containsKey('owner_email')) {
      context.handle(
        _ownerEmailMeta,
        ownerEmail.isAcceptableOrUnknown(data['owner_email']!, _ownerEmailMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerEmailMeta);
    }
    if (data.containsKey('user_name')) {
      context.handle(
        _userNameMeta,
        userName.isAcceptableOrUnknown(data['user_name']!, _userNameMeta),
      );
    } else if (isInserting) {
      context.missing(_userNameMeta);
    }
    if (data.containsKey('user_email')) {
      context.handle(
        _userEmailMeta,
        userEmail.isAcceptableOrUnknown(data['user_email']!, _userEmailMeta),
      );
    } else if (isInserting) {
      context.missing(_userEmailMeta);
    }
    if (data.containsKey('user_contact')) {
      context.handle(
        _userContactMeta,
        userContact.isAcceptableOrUnknown(
          data['user_contact']!,
          _userContactMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_userContactMeta);
    }
    if (data.containsKey('bug_title')) {
      context.handle(
        _bugTitleMeta,
        bugTitle.isAcceptableOrUnknown(data['bug_title']!, _bugTitleMeta),
      );
    } else if (isInserting) {
      context.missing(_bugTitleMeta);
    }
    if (data.containsKey('bug_category')) {
      context.handle(
        _bugCategoryMeta,
        bugCategory.isAcceptableOrUnknown(
          data['bug_category']!,
          _bugCategoryMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('device_info')) {
      context.handle(
        _deviceInfoMeta,
        deviceInfo.isAcceptableOrUnknown(data['device_info']!, _deviceInfoMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceInfoMeta);
    }
    if (data.containsKey('media_links')) {
      context.handle(
        _mediaLinksMeta,
        mediaLinks.isAcceptableOrUnknown(data['media_links']!, _mediaLinksMeta),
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
  FeedbackRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeedbackRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ownerUid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_uid'],
      )!,
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      )!,
      ownerEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_email'],
      )!,
      userName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_name'],
      )!,
      userEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_email'],
      )!,
      userContact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_contact'],
      )!,
      bugTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bug_title'],
      )!,
      bugCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bug_category'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      deviceInfo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_info'],
      )!,
      mediaLinks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_links'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FeedbackRecordsTable createAlias(String alias) {
    return $FeedbackRecordsTable(attachedDatabase, alias);
  }
}

class FeedbackRecord extends DataClass implements Insertable<FeedbackRecord> {
  final int id;
  final String ownerUid;
  final String ownerName;
  final String ownerEmail;
  final String userName;
  final String userEmail;
  final String userContact;
  final String bugTitle;
  final String bugCategory;
  final String description;
  final String deviceInfo;
  final String mediaLinks;
  final DateTime createdAt;
  const FeedbackRecord({
    required this.id,
    required this.ownerUid,
    required this.ownerName,
    required this.ownerEmail,
    required this.userName,
    required this.userEmail,
    required this.userContact,
    required this.bugTitle,
    required this.bugCategory,
    required this.description,
    required this.deviceInfo,
    required this.mediaLinks,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['owner_uid'] = Variable<String>(ownerUid);
    map['owner_name'] = Variable<String>(ownerName);
    map['owner_email'] = Variable<String>(ownerEmail);
    map['user_name'] = Variable<String>(userName);
    map['user_email'] = Variable<String>(userEmail);
    map['user_contact'] = Variable<String>(userContact);
    map['bug_title'] = Variable<String>(bugTitle);
    map['bug_category'] = Variable<String>(bugCategory);
    map['description'] = Variable<String>(description);
    map['device_info'] = Variable<String>(deviceInfo);
    map['media_links'] = Variable<String>(mediaLinks);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FeedbackRecordsCompanion toCompanion(bool nullToAbsent) {
    return FeedbackRecordsCompanion(
      id: Value(id),
      ownerUid: Value(ownerUid),
      ownerName: Value(ownerName),
      ownerEmail: Value(ownerEmail),
      userName: Value(userName),
      userEmail: Value(userEmail),
      userContact: Value(userContact),
      bugTitle: Value(bugTitle),
      bugCategory: Value(bugCategory),
      description: Value(description),
      deviceInfo: Value(deviceInfo),
      mediaLinks: Value(mediaLinks),
      createdAt: Value(createdAt),
    );
  }

  factory FeedbackRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeedbackRecord(
      id: serializer.fromJson<int>(json['id']),
      ownerUid: serializer.fromJson<String>(json['ownerUid']),
      ownerName: serializer.fromJson<String>(json['ownerName']),
      ownerEmail: serializer.fromJson<String>(json['ownerEmail']),
      userName: serializer.fromJson<String>(json['userName']),
      userEmail: serializer.fromJson<String>(json['userEmail']),
      userContact: serializer.fromJson<String>(json['userContact']),
      bugTitle: serializer.fromJson<String>(json['bugTitle']),
      bugCategory: serializer.fromJson<String>(json['bugCategory']),
      description: serializer.fromJson<String>(json['description']),
      deviceInfo: serializer.fromJson<String>(json['deviceInfo']),
      mediaLinks: serializer.fromJson<String>(json['mediaLinks']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ownerUid': serializer.toJson<String>(ownerUid),
      'ownerName': serializer.toJson<String>(ownerName),
      'ownerEmail': serializer.toJson<String>(ownerEmail),
      'userName': serializer.toJson<String>(userName),
      'userEmail': serializer.toJson<String>(userEmail),
      'userContact': serializer.toJson<String>(userContact),
      'bugTitle': serializer.toJson<String>(bugTitle),
      'bugCategory': serializer.toJson<String>(bugCategory),
      'description': serializer.toJson<String>(description),
      'deviceInfo': serializer.toJson<String>(deviceInfo),
      'mediaLinks': serializer.toJson<String>(mediaLinks),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FeedbackRecord copyWith({
    int? id,
    String? ownerUid,
    String? ownerName,
    String? ownerEmail,
    String? userName,
    String? userEmail,
    String? userContact,
    String? bugTitle,
    String? bugCategory,
    String? description,
    String? deviceInfo,
    String? mediaLinks,
    DateTime? createdAt,
  }) => FeedbackRecord(
    id: id ?? this.id,
    ownerUid: ownerUid ?? this.ownerUid,
    ownerName: ownerName ?? this.ownerName,
    ownerEmail: ownerEmail ?? this.ownerEmail,
    userName: userName ?? this.userName,
    userEmail: userEmail ?? this.userEmail,
    userContact: userContact ?? this.userContact,
    bugTitle: bugTitle ?? this.bugTitle,
    bugCategory: bugCategory ?? this.bugCategory,
    description: description ?? this.description,
    deviceInfo: deviceInfo ?? this.deviceInfo,
    mediaLinks: mediaLinks ?? this.mediaLinks,
    createdAt: createdAt ?? this.createdAt,
  );
  FeedbackRecord copyWithCompanion(FeedbackRecordsCompanion data) {
    return FeedbackRecord(
      id: data.id.present ? data.id.value : this.id,
      ownerUid: data.ownerUid.present ? data.ownerUid.value : this.ownerUid,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      ownerEmail: data.ownerEmail.present
          ? data.ownerEmail.value
          : this.ownerEmail,
      userName: data.userName.present ? data.userName.value : this.userName,
      userEmail: data.userEmail.present ? data.userEmail.value : this.userEmail,
      userContact: data.userContact.present
          ? data.userContact.value
          : this.userContact,
      bugTitle: data.bugTitle.present ? data.bugTitle.value : this.bugTitle,
      bugCategory: data.bugCategory.present
          ? data.bugCategory.value
          : this.bugCategory,
      description: data.description.present
          ? data.description.value
          : this.description,
      deviceInfo: data.deviceInfo.present
          ? data.deviceInfo.value
          : this.deviceInfo,
      mediaLinks: data.mediaLinks.present
          ? data.mediaLinks.value
          : this.mediaLinks,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeedbackRecord(')
          ..write('id: $id, ')
          ..write('ownerUid: $ownerUid, ')
          ..write('ownerName: $ownerName, ')
          ..write('ownerEmail: $ownerEmail, ')
          ..write('userName: $userName, ')
          ..write('userEmail: $userEmail, ')
          ..write('userContact: $userContact, ')
          ..write('bugTitle: $bugTitle, ')
          ..write('bugCategory: $bugCategory, ')
          ..write('description: $description, ')
          ..write('deviceInfo: $deviceInfo, ')
          ..write('mediaLinks: $mediaLinks, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ownerUid,
    ownerName,
    ownerEmail,
    userName,
    userEmail,
    userContact,
    bugTitle,
    bugCategory,
    description,
    deviceInfo,
    mediaLinks,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeedbackRecord &&
          other.id == this.id &&
          other.ownerUid == this.ownerUid &&
          other.ownerName == this.ownerName &&
          other.ownerEmail == this.ownerEmail &&
          other.userName == this.userName &&
          other.userEmail == this.userEmail &&
          other.userContact == this.userContact &&
          other.bugTitle == this.bugTitle &&
          other.bugCategory == this.bugCategory &&
          other.description == this.description &&
          other.deviceInfo == this.deviceInfo &&
          other.mediaLinks == this.mediaLinks &&
          other.createdAt == this.createdAt);
}

class FeedbackRecordsCompanion extends UpdateCompanion<FeedbackRecord> {
  final Value<int> id;
  final Value<String> ownerUid;
  final Value<String> ownerName;
  final Value<String> ownerEmail;
  final Value<String> userName;
  final Value<String> userEmail;
  final Value<String> userContact;
  final Value<String> bugTitle;
  final Value<String> bugCategory;
  final Value<String> description;
  final Value<String> deviceInfo;
  final Value<String> mediaLinks;
  final Value<DateTime> createdAt;
  const FeedbackRecordsCompanion({
    this.id = const Value.absent(),
    this.ownerUid = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.ownerEmail = const Value.absent(),
    this.userName = const Value.absent(),
    this.userEmail = const Value.absent(),
    this.userContact = const Value.absent(),
    this.bugTitle = const Value.absent(),
    this.bugCategory = const Value.absent(),
    this.description = const Value.absent(),
    this.deviceInfo = const Value.absent(),
    this.mediaLinks = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FeedbackRecordsCompanion.insert({
    this.id = const Value.absent(),
    required String ownerUid,
    required String ownerName,
    required String ownerEmail,
    required String userName,
    required String userEmail,
    required String userContact,
    required String bugTitle,
    this.bugCategory = const Value.absent(),
    required String description,
    required String deviceInfo,
    this.mediaLinks = const Value.absent(),
    required DateTime createdAt,
  }) : ownerUid = Value(ownerUid),
       ownerName = Value(ownerName),
       ownerEmail = Value(ownerEmail),
       userName = Value(userName),
       userEmail = Value(userEmail),
       userContact = Value(userContact),
       bugTitle = Value(bugTitle),
       description = Value(description),
       deviceInfo = Value(deviceInfo),
       createdAt = Value(createdAt);
  static Insertable<FeedbackRecord> custom({
    Expression<int>? id,
    Expression<String>? ownerUid,
    Expression<String>? ownerName,
    Expression<String>? ownerEmail,
    Expression<String>? userName,
    Expression<String>? userEmail,
    Expression<String>? userContact,
    Expression<String>? bugTitle,
    Expression<String>? bugCategory,
    Expression<String>? description,
    Expression<String>? deviceInfo,
    Expression<String>? mediaLinks,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerUid != null) 'owner_uid': ownerUid,
      if (ownerName != null) 'owner_name': ownerName,
      if (ownerEmail != null) 'owner_email': ownerEmail,
      if (userName != null) 'user_name': userName,
      if (userEmail != null) 'user_email': userEmail,
      if (userContact != null) 'user_contact': userContact,
      if (bugTitle != null) 'bug_title': bugTitle,
      if (bugCategory != null) 'bug_category': bugCategory,
      if (description != null) 'description': description,
      if (deviceInfo != null) 'device_info': deviceInfo,
      if (mediaLinks != null) 'media_links': mediaLinks,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FeedbackRecordsCompanion copyWith({
    Value<int>? id,
    Value<String>? ownerUid,
    Value<String>? ownerName,
    Value<String>? ownerEmail,
    Value<String>? userName,
    Value<String>? userEmail,
    Value<String>? userContact,
    Value<String>? bugTitle,
    Value<String>? bugCategory,
    Value<String>? description,
    Value<String>? deviceInfo,
    Value<String>? mediaLinks,
    Value<DateTime>? createdAt,
  }) {
    return FeedbackRecordsCompanion(
      id: id ?? this.id,
      ownerUid: ownerUid ?? this.ownerUid,
      ownerName: ownerName ?? this.ownerName,
      ownerEmail: ownerEmail ?? this.ownerEmail,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      userContact: userContact ?? this.userContact,
      bugTitle: bugTitle ?? this.bugTitle,
      bugCategory: bugCategory ?? this.bugCategory,
      description: description ?? this.description,
      deviceInfo: deviceInfo ?? this.deviceInfo,
      mediaLinks: mediaLinks ?? this.mediaLinks,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ownerUid.present) {
      map['owner_uid'] = Variable<String>(ownerUid.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (ownerEmail.present) {
      map['owner_email'] = Variable<String>(ownerEmail.value);
    }
    if (userName.present) {
      map['user_name'] = Variable<String>(userName.value);
    }
    if (userEmail.present) {
      map['user_email'] = Variable<String>(userEmail.value);
    }
    if (userContact.present) {
      map['user_contact'] = Variable<String>(userContact.value);
    }
    if (bugTitle.present) {
      map['bug_title'] = Variable<String>(bugTitle.value);
    }
    if (bugCategory.present) {
      map['bug_category'] = Variable<String>(bugCategory.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (deviceInfo.present) {
      map['device_info'] = Variable<String>(deviceInfo.value);
    }
    if (mediaLinks.present) {
      map['media_links'] = Variable<String>(mediaLinks.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeedbackRecordsCompanion(')
          ..write('id: $id, ')
          ..write('ownerUid: $ownerUid, ')
          ..write('ownerName: $ownerName, ')
          ..write('ownerEmail: $ownerEmail, ')
          ..write('userName: $userName, ')
          ..write('userEmail: $userEmail, ')
          ..write('userContact: $userContact, ')
          ..write('bugTitle: $bugTitle, ')
          ..write('bugCategory: $bugCategory, ')
          ..write('description: $description, ')
          ..write('deviceInfo: $deviceInfo, ')
          ..write('mediaLinks: $mediaLinks, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FeedbackRecordsTable feedbackRecords = $FeedbackRecordsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [feedbackRecords];
}

typedef $$FeedbackRecordsTableCreateCompanionBuilder =
    FeedbackRecordsCompanion Function({
      Value<int> id,
      required String ownerUid,
      required String ownerName,
      required String ownerEmail,
      required String userName,
      required String userEmail,
      required String userContact,
      required String bugTitle,
      Value<String> bugCategory,
      required String description,
      required String deviceInfo,
      Value<String> mediaLinks,
      required DateTime createdAt,
    });
typedef $$FeedbackRecordsTableUpdateCompanionBuilder =
    FeedbackRecordsCompanion Function({
      Value<int> id,
      Value<String> ownerUid,
      Value<String> ownerName,
      Value<String> ownerEmail,
      Value<String> userName,
      Value<String> userEmail,
      Value<String> userContact,
      Value<String> bugTitle,
      Value<String> bugCategory,
      Value<String> description,
      Value<String> deviceInfo,
      Value<String> mediaLinks,
      Value<DateTime> createdAt,
    });

class $$FeedbackRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $FeedbackRecordsTable> {
  $$FeedbackRecordsTableFilterComposer({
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

  ColumnFilters<String> get ownerUid => $composableBuilder(
    column: $table.ownerUid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerEmail => $composableBuilder(
    column: $table.ownerEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userEmail => $composableBuilder(
    column: $table.userEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userContact => $composableBuilder(
    column: $table.userContact,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bugTitle => $composableBuilder(
    column: $table.bugTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bugCategory => $composableBuilder(
    column: $table.bugCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceInfo => $composableBuilder(
    column: $table.deviceInfo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mediaLinks => $composableBuilder(
    column: $table.mediaLinks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FeedbackRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $FeedbackRecordsTable> {
  $$FeedbackRecordsTableOrderingComposer({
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

  ColumnOrderings<String> get ownerUid => $composableBuilder(
    column: $table.ownerUid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerEmail => $composableBuilder(
    column: $table.ownerEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userEmail => $composableBuilder(
    column: $table.userEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userContact => $composableBuilder(
    column: $table.userContact,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bugTitle => $composableBuilder(
    column: $table.bugTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bugCategory => $composableBuilder(
    column: $table.bugCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceInfo => $composableBuilder(
    column: $table.deviceInfo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mediaLinks => $composableBuilder(
    column: $table.mediaLinks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FeedbackRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeedbackRecordsTable> {
  $$FeedbackRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerUid =>
      $composableBuilder(column: $table.ownerUid, builder: (column) => column);

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get ownerEmail => $composableBuilder(
    column: $table.ownerEmail,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userName =>
      $composableBuilder(column: $table.userName, builder: (column) => column);

  GeneratedColumn<String> get userEmail =>
      $composableBuilder(column: $table.userEmail, builder: (column) => column);

  GeneratedColumn<String> get userContact => $composableBuilder(
    column: $table.userContact,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bugTitle =>
      $composableBuilder(column: $table.bugTitle, builder: (column) => column);

  GeneratedColumn<String> get bugCategory => $composableBuilder(
    column: $table.bugCategory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deviceInfo => $composableBuilder(
    column: $table.deviceInfo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mediaLinks => $composableBuilder(
    column: $table.mediaLinks,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$FeedbackRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FeedbackRecordsTable,
          FeedbackRecord,
          $$FeedbackRecordsTableFilterComposer,
          $$FeedbackRecordsTableOrderingComposer,
          $$FeedbackRecordsTableAnnotationComposer,
          $$FeedbackRecordsTableCreateCompanionBuilder,
          $$FeedbackRecordsTableUpdateCompanionBuilder,
          (
            FeedbackRecord,
            BaseReferences<
              _$AppDatabase,
              $FeedbackRecordsTable,
              FeedbackRecord
            >,
          ),
          FeedbackRecord,
          PrefetchHooks Function()
        > {
  $$FeedbackRecordsTableTableManager(
    _$AppDatabase db,
    $FeedbackRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeedbackRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeedbackRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FeedbackRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> ownerUid = const Value.absent(),
                Value<String> ownerName = const Value.absent(),
                Value<String> ownerEmail = const Value.absent(),
                Value<String> userName = const Value.absent(),
                Value<String> userEmail = const Value.absent(),
                Value<String> userContact = const Value.absent(),
                Value<String> bugTitle = const Value.absent(),
                Value<String> bugCategory = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> deviceInfo = const Value.absent(),
                Value<String> mediaLinks = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FeedbackRecordsCompanion(
                id: id,
                ownerUid: ownerUid,
                ownerName: ownerName,
                ownerEmail: ownerEmail,
                userName: userName,
                userEmail: userEmail,
                userContact: userContact,
                bugTitle: bugTitle,
                bugCategory: bugCategory,
                description: description,
                deviceInfo: deviceInfo,
                mediaLinks: mediaLinks,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String ownerUid,
                required String ownerName,
                required String ownerEmail,
                required String userName,
                required String userEmail,
                required String userContact,
                required String bugTitle,
                Value<String> bugCategory = const Value.absent(),
                required String description,
                required String deviceInfo,
                Value<String> mediaLinks = const Value.absent(),
                required DateTime createdAt,
              }) => FeedbackRecordsCompanion.insert(
                id: id,
                ownerUid: ownerUid,
                ownerName: ownerName,
                ownerEmail: ownerEmail,
                userName: userName,
                userEmail: userEmail,
                userContact: userContact,
                bugTitle: bugTitle,
                bugCategory: bugCategory,
                description: description,
                deviceInfo: deviceInfo,
                mediaLinks: mediaLinks,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FeedbackRecordsTable, FeedbackRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FeedbackRecordsTable,
                    FeedbackRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FeedbackRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FeedbackRecordsTable,
      FeedbackRecord,
      $$FeedbackRecordsTableFilterComposer,
      $$FeedbackRecordsTableOrderingComposer,
      $$FeedbackRecordsTableAnnotationComposer,
      $$FeedbackRecordsTableCreateCompanionBuilder,
      $$FeedbackRecordsTableUpdateCompanionBuilder,
      (
        FeedbackRecord,
        BaseReferences<_$AppDatabase, $FeedbackRecordsTable, FeedbackRecord>,
      ),
      FeedbackRecord,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FeedbackRecordsTableTableManager get feedbackRecords =>
      $$FeedbackRecordsTableTableManager(_db, _db.feedbackRecords);
}
