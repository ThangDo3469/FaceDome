import 'dart:async';

import 'package:face/features/auth/models/app_user.dart';
import 'package:face/features/auth/repositories/local_user_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_providers.g.dart';

@riverpod
LocalUserRepository userRepository(Ref ref) {
  return LocalUserRepository();
}

@riverpod
class UsersController extends _$UsersController {
  LocalUserRepository get _repository => ref.read(userRepositoryProvider);

  @override
  Future<List<AppUser>> build() {
    return _repository.getUsers();
  }

  Future<void> reload() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_repository.getUsers);
  }

  Future<void> createUser({
    required String fullName,
    required String employeeCode,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _repository.createUser(
        fullName: fullName,
        employeeCode: employeeCode,
      );
      return _repository.getUsers();
    });
  }

  Future<void> markFaceEnrolled(String userId, bool value) async {
    await _repository.markFaceEnrolled(userId: userId, value: value);
    state = AsyncData(await _repository.getUsers());
  }
}

@riverpod
Future<AppUser?> userById(Ref ref, String userId) {
  return ref.read(userRepositoryProvider).findById(userId);
}
