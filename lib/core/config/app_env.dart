/// CompreFace chạy Docker: clone https://github.com/exadel-inc/CompreFace,
/// trong repo đó: `docker-compose up -d` → UI http://localhost:8000 → tạo Application (Recognition) → copy API key.
///
/// API key: sửa [compreFaceApiKey] default bên dưới, hoặc:
/// `flutter run --dart-define=COMPREFACE_API_KEY=... --dart-define=COMPREFACE_BASE_URL=http://127.0.0.1:8000`
class AppEnv {
  static const String compreFaceBaseUrl = String.fromEnvironment(
    'COMPREFACE_BASE_URL',
    defaultValue: 'http://127.0.0.1:8000',
  );

  /// Điền API key từ CompreFace UI (Application), hoặc dùng --dart-define=COMPREFACE_API_KEY=
  static const String compreFaceApiKey = String.fromEnvironment(
    'COMPREFACE_API_KEY',
    defaultValue: '7c68766d-ecde-4f9a-b7b7-4ccc141c3758',
  );

  static const double minSimilarity = 0.75;

  /// Bật kiểm tra GPS: chỉ chấm công khi trong bán kính [allowedRadiusMeters] quanh điểm làm việc.
  /// Tắt khi dev: `--dart-define=ENABLE_LOCATION_GEOFENCE=false`
  static const bool enableLocationGeofence = bool.fromEnvironment(
    'ENABLE_LOCATION_GEOFENCE',
    defaultValue: true,
  );

  /// Tọa độ địa điểm cho phép chấm công (WGS84).
  /// Mặc định đang đặt **xa Việt Nam** (New York) để bạn test: đứng tại VN sẽ luôn “ngoài vùng”.
  /// Khi deploy thật: đổi default hoặc `--dart-define=OFFICE_LAT=... --dart-define=OFFICE_LON=...`
  static const String _officeLatStr = String.fromEnvironment(
    'OFFICE_LAT',
    defaultValue: '40.6892',
  );
  static const String _officeLonStr = String.fromEnvironment(
    'OFFICE_LON',
    defaultValue: '-74.0445',
  );
  static const String _officeRadiusStr = String.fromEnvironment(
    'OFFICE_RADIUS_M',
    defaultValue: '100',
  );

  static double get officeLatitude =>
      double.tryParse(_officeLatStr) ?? 40.6892;
  static double get officeLongitude =>
      double.tryParse(_officeLonStr) ?? -74.0445;

  /// Bán kính chấp nhận (mét).
  static double get allowedRadiusMeters =>
      double.tryParse(_officeRadiusStr) ?? 100;
}
