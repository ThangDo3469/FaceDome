import 'package:face/core/config/app_env.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:geolocator/geolocator.dart';

/// Kết quả kiểm tra vị trí trước khi ghi nhận chấm công.
class AttendanceLocationResult {
  const AttendanceLocationResult({
    required this.ok,
    required this.message,
    this.distanceMeters,
    this.latitude,
    this.longitude,
  });

  final bool ok;
  final String message;
  final double? distanceMeters;
  final double? latitude;
  final double? longitude;
}

class AttendanceLocationService {
  AttendanceLocationService._();

  /// Thông báo khi đã có GPS nhưng không nằm trong vùng công ty (dùng cho UI / SnackBar).
  static const String wrongOfficeLocationMessage =
      'Bạn đang không ở địa chỉ công ty. Hãy đến công ty chấm công.';

  /// So khảng cách hiện tại với điểm [AppEnv.officeLatitude]/[AppEnv.officeLongitude].
  /// Trên **Chrome/web** vẫn kiểm tra (Geolocation API); cần cho phép vị trí khi trình duyệt hỏi.
  static Future<AttendanceLocationResult> verifyAtOffice() async {
    if (!AppEnv.enableLocationGeofence) {
      return const AttendanceLocationResult(
        ok: true,
        message: 'Đã tắt kiểm tra vị trí (ENABLE_LOCATION_GEOFENCE=false).',
      );
    }

    // Trên mobile/desktop app; trên web API này thường không đáng tin — bỏ qua.
    if (!kIsWeb) {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return const AttendanceLocationResult(
          ok: false,
          message: 'Vui lòng bật dịch vụ định vị (GPS) trên thiết bị.',
        );
      }
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return const AttendanceLocationResult(
        ok: false,
        message: 'Cần quyền truy cập vị trí để chấm công tại địa điểm quy định.',
      );
    }

    Position position;
    try {
      position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
    } catch (_) {
      return AttendanceLocationResult(
        ok: false,
        message: kIsWeb
            ? 'Không lấy được vị trí trên trình duyệt. Hãy cho phép định vị hoặc dùng HTTPS/localhost.'
            : 'Không lấy được vị trí hiện tại. Thử lại sau khi bật GPS.',
      );
    }

    final distance = Geolocator.distanceBetween(
      AppEnv.officeLatitude,
      AppEnv.officeLongitude,
      position.latitude,
      position.longitude,
    );

    if (distance > AppEnv.allowedRadiusMeters) {
      return AttendanceLocationResult(
        ok: false,
        message: wrongOfficeLocationMessage,
        distanceMeters: distance,
        latitude: position.latitude,
        longitude: position.longitude,
      );
    }

    return AttendanceLocationResult(
      ok: true,
      message: 'Đã xác nhận đúng khu vực chấm công.',
      distanceMeters: distance,
      latitude: position.latitude,
      longitude: position.longitude,
    );
  }
}
