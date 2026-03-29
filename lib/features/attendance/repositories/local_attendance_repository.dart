import 'dart:convert';

import 'package:face/features/attendance/models/attendance_record.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalAttendanceRepository {
  static const String _storageKey = 'attendance_records_v1';

  Future<List<AttendanceRecord>> getRecords() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return const <AttendanceRecord>[];
    }

    final decoded = jsonDecode(raw);
    if (decoded is! List<dynamic>) {
      return const <AttendanceRecord>[];
    }

    return decoded
        .whereType<Map<String, dynamic>>()
        .map(AttendanceRecord.fromJson)
        .toList()
      ..sort((a, b) => b.capturedAt.compareTo(a.capturedAt));
  }

  Future<void> addRecord(AttendanceRecord record) async {
    final records = await getRecords();
    final updated = <AttendanceRecord>[record, ...records];
    await _saveRecords(updated);
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }

  Future<void> _saveRecords(List<AttendanceRecord> records) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(records.map((r) => r.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }
}
