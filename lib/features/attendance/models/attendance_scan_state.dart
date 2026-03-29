import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_scan_state.freezed.dart';
part 'attendance_scan_state.g.dart';

@freezed
class AttendanceScanState with _$AttendanceScanState {
  const factory AttendanceScanState({
    required bool isProcessing,
    String? statusMessage,
    String? errorMessage,
    String? matchedName,
    double? similarity,
    DateTime? matchedAt,
  }) = _AttendanceScanState;

  factory AttendanceScanState.initial() {
    return const AttendanceScanState(
      isProcessing: false,
      statusMessage: 'Đưa khuôn mặt vào khung để bắt đầu chấm công.',
    );
  }

  factory AttendanceScanState.fromJson(Map<String, dynamic> json) =>
      _$AttendanceScanStateFromJson(json);
}
