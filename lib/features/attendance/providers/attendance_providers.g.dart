// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$attendanceRepositoryHash() =>
    r'717afd17372cea62047bbfc6086f0ad7e7aeb393';

/// See also [attendanceRepository].
@ProviderFor(attendanceRepository)
final attendanceRepositoryProvider =
    AutoDisposeProvider<LocalAttendanceRepository>.internal(
      attendanceRepository,
      name: r'attendanceRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$attendanceRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AttendanceRepositoryRef =
    AutoDisposeProviderRef<LocalAttendanceRepository>;
String _$attendanceControllerHash() =>
    r'03e63a2215150165902644be6a068756c20dde00';

/// See also [AttendanceController].
@ProviderFor(AttendanceController)
final attendanceControllerProvider =
    AutoDisposeAsyncNotifierProvider<
      AttendanceController,
      List<AttendanceRecord>
    >.internal(
      AttendanceController.new,
      name: r'attendanceControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$attendanceControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$AttendanceController =
    AutoDisposeAsyncNotifier<List<AttendanceRecord>>;
String _$attendanceScanControllerHash() =>
    r'3dd79654d72b26c858a18dba6abb923b5e3c7d72';

/// See also [AttendanceScanController].
@ProviderFor(AttendanceScanController)
final attendanceScanControllerProvider =
    AutoDisposeNotifierProvider<
      AttendanceScanController,
      AttendanceScanState
    >.internal(
      AttendanceScanController.new,
      name: r'attendanceScanControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$attendanceScanControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$AttendanceScanController = AutoDisposeNotifier<AttendanceScanState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
