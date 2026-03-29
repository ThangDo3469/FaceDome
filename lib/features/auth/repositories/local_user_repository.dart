import 'dart:convert';

import 'package:face/features/auth/models/app_user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalUserRepository {
  static const String _storageKey = 'app_users_v1';

  Future<List<AppUser>> getUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return const <AppUser>[];
    }

    final decoded = jsonDecode(raw);
    if (decoded is! List<dynamic>) {
      return const <AppUser>[];
    }

    return decoded
        .whereType<Map<String, dynamic>>()
        .map(AppUser.fromJson)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<AppUser> createUser({
    required String fullName,
    required String employeeCode,
  }) async {
    final users = await getUsers();
    final normalized = employeeCode.trim().toLowerCase();
    final alreadyExists = users.any(
      (u) => u.employeeCode.trim().toLowerCase() == normalized,
    );

    if (alreadyExists) {
      throw StateError('Mã nhân sự đã tồn tại.');
    }

    final now = DateTime.now();
    final user = AppUser(
      id: now.microsecondsSinceEpoch.toString(),
      fullName: fullName.trim(),
      employeeCode: employeeCode.trim(),
      subjectId: 'emp_${employeeCode.trim()}',
      faceEnrolled: false,
      createdAt: now,
    );

    final updated = <AppUser>[user, ...users];
    await _saveUsers(updated);
    return user;
  }

  Future<void> markFaceEnrolled({
    required String userId,
    required bool value,
  }) async {
    final users = await getUsers();
    final updated = users
        .map((u) => u.id == userId ? u.copyWith(faceEnrolled: value) : u)
        .toList();
    await _saveUsers(updated);
  }

  Future<AppUser?> findBySubject(String subjectId) async {
    final users = await getUsers();
    try {
      return users.firstWhere((u) => u.subjectId == subjectId);
    } catch (_) {
      return null;
    }
  }

  Future<AppUser?> findById(String id) async {
    final users = await getUsers();
    try {
      return users.firstWhere((u) => u.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> _saveUsers(List<AppUser> users) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(users.map((u) => u.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }
}
