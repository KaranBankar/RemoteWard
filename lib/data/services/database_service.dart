import 'dart:convert';

import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../models/feedback_entry.dart';

class DatabaseService {
  DatabaseService(this._db);

  final AppDatabase _db;

  Future<int> count() async {
    final countExp = _db.feedbackRecords.id.count();
    final query = _db.selectOnly(_db.feedbackRecords)..addColumns([countExp]);
    final row = await query.getSingle();
    return row.read(countExp) ?? 0;
  }

  Future<List<FeedbackEntry>> getAll() async {
    final rows =
        await (_db.select(_db.feedbackRecords)..orderBy([
              (table) => OrderingTerm.asc(table.createdAt),
            ]))
            .get();
    return rows.map(_toEntry).toList();
  }

  Future<int> insert(FeedbackEntry entry) {
    return _db
        .into(_db.feedbackRecords)
        .insert(
          FeedbackRecordsCompanion.insert(
            ownerUid: entry.ownerUid,
            ownerName: entry.ownerName,
            ownerEmail: entry.ownerEmail,
            userName: entry.userName,
            userEmail: entry.userEmail,
            userContact: entry.userContact,
            bugTitle: entry.bugTitle,
            bugCategory: Value(entry.bugCategory),
            description: entry.description,
            deviceInfo: entry.deviceInfo,
            mediaLinks: Value(jsonEncode(entry.mediaLinks)),
            createdAt: entry.createdAt,
          ),
        );
  }

  FeedbackEntry _toEntry(FeedbackRecord row) {
    return FeedbackEntry(
      id: row.id,
      ownerUid: row.ownerUid,
      ownerName: row.ownerName,
      ownerEmail: row.ownerEmail,
      userName: row.userName,
      userEmail: row.userEmail,
      userContact: row.userContact,
      bugTitle: row.bugTitle,
      bugCategory: row.bugCategory,
      description: row.description,
      deviceInfo: row.deviceInfo,
      mediaLinks: _decodeLinks(row.mediaLinks),
      createdAt: row.createdAt,
    );
  }

  List<String> _decodeLinks(String raw) {
    if (raw.trim().isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.map((item) => item.toString()).toList();
      }
    } catch (_) {
      return [raw];
    }
    return const [];
  }
}
