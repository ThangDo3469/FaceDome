// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'face_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$compreFaceApiServiceHash() =>
    r'494c86249f5fa5bc5401525bb910232a7e4756c4';

/// See also [compreFaceApiService].
@ProviderFor(compreFaceApiService)
final compreFaceApiServiceProvider =
    AutoDisposeProvider<CompreFaceApiService>.internal(
      compreFaceApiService,
      name: r'compreFaceApiServiceProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$compreFaceApiServiceHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CompreFaceApiServiceRef = AutoDisposeProviderRef<CompreFaceApiService>;
String _$faceRepositoryHash() => r'cef4e9a04763b5eba568f8bf56cecf027de27949';

/// See also [faceRepository].
@ProviderFor(faceRepository)
final faceRepositoryProvider = AutoDisposeProvider<FaceRepository>.internal(
  faceRepository,
  name: r'faceRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$faceRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FaceRepositoryRef = AutoDisposeProviderRef<FaceRepository>;
String _$faceEnrollmentControllerHash() =>
    r'97af76a41f835fce487fef63cae2831d1cfc16e3';

/// See also [FaceEnrollmentController].
@ProviderFor(FaceEnrollmentController)
final faceEnrollmentControllerProvider =
    AutoDisposeAsyncNotifierProvider<FaceEnrollmentController, void>.internal(
      FaceEnrollmentController.new,
      name: r'faceEnrollmentControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$faceEnrollmentControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$FaceEnrollmentController = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
