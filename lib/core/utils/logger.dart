import 'dart:developer';

void appLog(String message, {Object? error, StackTrace? stackTrace}) {
  log(
    message,
    name: 'face_attendance_demo',
    error: error,
    stackTrace: stackTrace,
  );
}
