import 'dart:async';
import 'dart:typed_data';

import 'package:face/core/network/dio_client.dart';
import 'package:face/features/auth/models/app_user.dart';
import 'package:face/features/auth/providers/user_providers.dart';
import 'package:face/features/face/data/compre_face_api_service.dart';
import 'package:face/features/face/repositories/face_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'face_providers.g.dart';

@riverpod
CompreFaceApiService compreFaceApiService(Ref ref) {
  return CompreFaceApiService(ref.watch(dioClientProvider));
}

@riverpod
FaceRepository faceRepository(Ref ref) {
  return FaceRepository(ref.watch(compreFaceApiServiceProvider));
}

@riverpod
class FaceEnrollmentController extends _$FaceEnrollmentController {
  @override
  FutureOr<void> build() {}

  Future<void> enrollFace(AppUser user, Uint8List imageBytes) async {
    state = const AsyncLoading();
    try {
      await ref.read(faceRepositoryProvider).enrollUserFace(user, imageBytes);
      await ref
          .read(usersControllerProvider.notifier)
          .markFaceEnrolled(user.id, true);
      // Gán state thành công
      state = const AsyncData(null);
    } catch (e, st) {
      final isDoubleCompleter = e.toString().contains('Future already completed');
      if (!isDoubleCompleter) {
        state = AsyncError(e, st);
      }
      rethrow;
    }
  }
}
