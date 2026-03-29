// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_scan_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AttendanceScanState _$AttendanceScanStateFromJson(Map<String, dynamic> json) {
  return _AttendanceScanState.fromJson(json);
}

/// @nodoc
mixin _$AttendanceScanState {
  bool get isProcessing => throw _privateConstructorUsedError;
  String? get statusMessage => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  String? get matchedName => throw _privateConstructorUsedError;
  double? get similarity => throw _privateConstructorUsedError;
  DateTime? get matchedAt => throw _privateConstructorUsedError;

  /// Serializes this AttendanceScanState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttendanceScanState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendanceScanStateCopyWith<AttendanceScanState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendanceScanStateCopyWith<$Res> {
  factory $AttendanceScanStateCopyWith(
    AttendanceScanState value,
    $Res Function(AttendanceScanState) then,
  ) = _$AttendanceScanStateCopyWithImpl<$Res, AttendanceScanState>;
  @useResult
  $Res call({
    bool isProcessing,
    String? statusMessage,
    String? errorMessage,
    String? matchedName,
    double? similarity,
    DateTime? matchedAt,
  });
}

/// @nodoc
class _$AttendanceScanStateCopyWithImpl<$Res, $Val extends AttendanceScanState>
    implements $AttendanceScanStateCopyWith<$Res> {
  _$AttendanceScanStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendanceScanState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isProcessing = null,
    Object? statusMessage = freezed,
    Object? errorMessage = freezed,
    Object? matchedName = freezed,
    Object? similarity = freezed,
    Object? matchedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            isProcessing: null == isProcessing
                ? _value.isProcessing
                : isProcessing // ignore: cast_nullable_to_non_nullable
                      as bool,
            statusMessage: freezed == statusMessage
                ? _value.statusMessage
                : statusMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
            errorMessage: freezed == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
            matchedName: freezed == matchedName
                ? _value.matchedName
                : matchedName // ignore: cast_nullable_to_non_nullable
                      as String?,
            similarity: freezed == similarity
                ? _value.similarity
                : similarity // ignore: cast_nullable_to_non_nullable
                      as double?,
            matchedAt: freezed == matchedAt
                ? _value.matchedAt
                : matchedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AttendanceScanStateImplCopyWith<$Res>
    implements $AttendanceScanStateCopyWith<$Res> {
  factory _$$AttendanceScanStateImplCopyWith(
    _$AttendanceScanStateImpl value,
    $Res Function(_$AttendanceScanStateImpl) then,
  ) = __$$AttendanceScanStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool isProcessing,
    String? statusMessage,
    String? errorMessage,
    String? matchedName,
    double? similarity,
    DateTime? matchedAt,
  });
}

/// @nodoc
class __$$AttendanceScanStateImplCopyWithImpl<$Res>
    extends _$AttendanceScanStateCopyWithImpl<$Res, _$AttendanceScanStateImpl>
    implements _$$AttendanceScanStateImplCopyWith<$Res> {
  __$$AttendanceScanStateImplCopyWithImpl(
    _$AttendanceScanStateImpl _value,
    $Res Function(_$AttendanceScanStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AttendanceScanState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isProcessing = null,
    Object? statusMessage = freezed,
    Object? errorMessage = freezed,
    Object? matchedName = freezed,
    Object? similarity = freezed,
    Object? matchedAt = freezed,
  }) {
    return _then(
      _$AttendanceScanStateImpl(
        isProcessing: null == isProcessing
            ? _value.isProcessing
            : isProcessing // ignore: cast_nullable_to_non_nullable
                  as bool,
        statusMessage: freezed == statusMessage
            ? _value.statusMessage
            : statusMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
        matchedName: freezed == matchedName
            ? _value.matchedName
            : matchedName // ignore: cast_nullable_to_non_nullable
                  as String?,
        similarity: freezed == similarity
            ? _value.similarity
            : similarity // ignore: cast_nullable_to_non_nullable
                  as double?,
        matchedAt: freezed == matchedAt
            ? _value.matchedAt
            : matchedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AttendanceScanStateImpl implements _AttendanceScanState {
  const _$AttendanceScanStateImpl({
    required this.isProcessing,
    this.statusMessage,
    this.errorMessage,
    this.matchedName,
    this.similarity,
    this.matchedAt,
  });

  factory _$AttendanceScanStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$AttendanceScanStateImplFromJson(json);

  @override
  final bool isProcessing;
  @override
  final String? statusMessage;
  @override
  final String? errorMessage;
  @override
  final String? matchedName;
  @override
  final double? similarity;
  @override
  final DateTime? matchedAt;

  @override
  String toString() {
    return 'AttendanceScanState(isProcessing: $isProcessing, statusMessage: $statusMessage, errorMessage: $errorMessage, matchedName: $matchedName, similarity: $similarity, matchedAt: $matchedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttendanceScanStateImpl &&
            (identical(other.isProcessing, isProcessing) ||
                other.isProcessing == isProcessing) &&
            (identical(other.statusMessage, statusMessage) ||
                other.statusMessage == statusMessage) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.matchedName, matchedName) ||
                other.matchedName == matchedName) &&
            (identical(other.similarity, similarity) ||
                other.similarity == similarity) &&
            (identical(other.matchedAt, matchedAt) ||
                other.matchedAt == matchedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    isProcessing,
    statusMessage,
    errorMessage,
    matchedName,
    similarity,
    matchedAt,
  );

  /// Create a copy of AttendanceScanState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendanceScanStateImplCopyWith<_$AttendanceScanStateImpl> get copyWith =>
      __$$AttendanceScanStateImplCopyWithImpl<_$AttendanceScanStateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AttendanceScanStateImplToJson(this);
  }
}

abstract class _AttendanceScanState implements AttendanceScanState {
  const factory _AttendanceScanState({
    required final bool isProcessing,
    final String? statusMessage,
    final String? errorMessage,
    final String? matchedName,
    final double? similarity,
    final DateTime? matchedAt,
  }) = _$AttendanceScanStateImpl;

  factory _AttendanceScanState.fromJson(Map<String, dynamic> json) =
      _$AttendanceScanStateImpl.fromJson;

  @override
  bool get isProcessing;
  @override
  String? get statusMessage;
  @override
  String? get errorMessage;
  @override
  String? get matchedName;
  @override
  double? get similarity;
  @override
  DateTime? get matchedAt;

  /// Create a copy of AttendanceScanState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendanceScanStateImplCopyWith<_$AttendanceScanStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
