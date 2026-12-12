import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class FeedbackRecords extends Table {
  @override
  String get tableName => 'feedback_records';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get ownerUid => text()();
  TextColumn get ownerName => text()();
  TextColumn get ownerEmail => text()();
  TextColumn get userName => text()();
  TextColumn get userEmail => text()();
  TextColumn get userContact => text()();
  TextColumn get bugTitle => text()();
  TextColumn get bugCategory => text().withDefault(const Constant(''))();
  TextColumn get description => text()();
  TextColumn get deviceInfo => text()();
  TextColumn get mediaLinks => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime()();
}

@DriftDatabase(tables: [FeedbackRecords])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_open());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _open() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'remote_ward.sqlite'));
    return NativeDatabase(file);
  });
}
