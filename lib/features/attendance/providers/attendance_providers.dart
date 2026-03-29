import 'dart:async';
import 'dart:typed_data';

import 'package:face/core/services/attendance_location_service.dart';
import 'package:face/core/utils/logger.dart';
import 'package:face/features/attendance/models/attendance_record.dart';
import 'package:face/features/attendance/models/attendance_scan_state.dart';
import 'package:face/features/attendance/repositories/local_attendance_repository.dart';
import 'package:face/features/auth/models/app_user.dart';
import 'package:face/features/auth/providers/user_providers.dart';
import 'package:face/features/face/providers/face_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'attendance_providers.g.dart';

@riverpod
LocalAttendanceRepository attendanceRepository(Ref ref) {
  return LocalAttendanceRepository();
}

@riverpod
class AttendanceController extends _$AttendanceController {
  LocalAttendanceRepository get _repository =>
      ref.read(attendanceRepositoryProvider);

  @override
  Future<List<AttendanceRecord>> build() {
    return _repository.getRecords();
  }

  Future<void> addAttendance(
    AppUser user,
    double similarity, {
    double? checkInLatitude,
    double? checkInLongitude,
  }) async {
    final now = DateTime.now();
    final record = AttendanceRecord(
      id: now.microsecondsSinceEpoch.toString(),
      userId: user.id,
      userName: user.fullName,
      similarity: similarity,
      capturedAt: now,
      checkInLatitude: checkInLatitude,
      checkInLongitude: checkInLongitude,
    );

    await _repository.addRecord(record);
    state = AsyncData(await _repository.getRecords());
  }

  Future<void> clearRecords() async {
    await _repository.clearAll();
    state = const AsyncData(<AttendanceRecord>[]);
  }
}

@riverpod
class AttendanceScanController extends _$AttendanceScanController {
  @override
  AttendanceScanState build() {
    return AttendanceScanState.initial();
  }

  Future<void> processSnapshot(Uint8List imageBytes) async {
    if (state.isProcessing) {
      return;
    }

    state = state.copyWith(
      isProcessing: true,
      errorMessage: null,
      statusMessage: 'Đang nhận diện khuôn mặt...',
    );

    try {
      final match = await ref
          .read(faceRepositoryProvider)
          .recognize(imageBytes);
      if (match == null) {
        state = state.copyWith(
          isProcessing: false,
          matchedName: null,
          similarity: null,
          matchedAt: null,
          statusMessage: 'Không tìm thấy kết quả hợp lệ từ CompreFace.',
        );
        return;
      }

      final user = await ref
          .read(userRepositoryProvider)
          .findBySubject(match.subjectId);
      if (user == null) {
        state = state.copyWith(
          isProcessing: false,
          matchedName: null,
          similarity: match.similarity,
          matchedAt: null,
          statusMessage: 'Nhận diện được subject nhưng không có user local.',
        );
        return;
      }

      state = state.copyWith(
        statusMessage: 'Đang kiểm tra vị trí...',
      );

      final location = await AttendanceLocationService.verifyAtOffice();
      if (!location.ok) {
        state = state.copyWith(
          isProcessing: false,
          matchedName: null,
          similarity: match.similarity,
          matchedAt: null,
          statusMessage: location.message,
        );
        return;
      }

      await ref.read(attendanceControllerProvider.notifier).addAttendance(
            user,
            match.similarity,
            checkInLatitude: location.latitude,
            checkInLongitude: location.longitude,
          );

      state = state.copyWith(
        isProcessing: false,
        errorMessage: null,
        statusMessage: '${user.fullName} đã chấm công thành công.',
        matchedName: user.fullName,
        similarity: match.similarity,
        matchedAt: DateTime.now(),
      );
    } catch (error, stackTrace) {
      appLog(
        'Lỗi khi xử lý snapshot chấm công.',
        error: error,
        stackTrace: stackTrace,
      );
      state = state.copyWith(
        isProcessing: false,
        errorMessage: error.toString(),
        statusMessage: 'Có lỗi xảy ra khi chấm công.',
      );
    }
  }

  void setHint(String message, {bool clearMatched = false}) {
    if (state.isProcessing) {
      return;
    }

    state = state.copyWith(
      statusMessage: message,
      errorMessage: null,
      matchedName: clearMatched ? null : state.matchedName,
      similarity: clearMatched ? null : state.similarity,
      matchedAt: clearMatched ? null : state.matchedAt,
    );
  }
}
