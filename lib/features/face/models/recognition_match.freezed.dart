// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recognition_match.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RecognitionMatch _$RecognitionMatchFromJson(Map<String, dynamic> json) {
  return _RecognitionMatch.fromJson(json);
}

/// @nodoc
mixin _$RecognitionMatch {
  String get subjectId => throw _privateConstructorUsedError;
  double get similarity => throw _privateConstructorUsedError;

  /// Serializes this RecognitionMatch to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RecognitionMatch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecognitionMatchCopyWith<RecognitionMatch> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecognitionMatchCopyWith<$Res> {
  factory $RecognitionMatchCopyWith(
    RecognitionMatch value,
    $Res Function(RecognitionMatch) then,
  ) = _$RecognitionMatchCopyWithImpl<$Res, RecognitionMatch>;
  @useResult
  $Res call({String subjectId, double similarity});
}

/// @nodoc
class _$RecognitionMatchCopyWithImpl<$Res, $Val extends RecognitionMatch>
    implements $RecognitionMatchCopyWith<$Res> {
  _$RecognitionMatchCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecognitionMatch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? subjectId = null, Object? similarity = null}) {
    return _then(
      _value.copyWith(
            subjectId: null == subjectId
                ? _value.subjectId
                : subjectId // ignore: cast_nullable_to_non_nullable
                      as String,
            similarity: null == similarity
                ? _value.similarity
                : similarity // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RecognitionMatchImplCopyWith<$Res>
    implements $RecognitionMatchCopyWith<$Res> {
  factory _$$RecognitionMatchImplCopyWith(
    _$RecognitionMatchImpl value,
    $Res Function(_$RecognitionMatchImpl) then,
  ) = __$$RecognitionMatchImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String subjectId, double similarity});
}

/// @nodoc
class __$$RecognitionMatchImplCopyWithImpl<$Res>
    extends _$RecognitionMatchCopyWithImpl<$Res, _$RecognitionMatchImpl>
    implements _$$RecognitionMatchImplCopyWith<$Res> {
  __$$RecognitionMatchImplCopyWithImpl(
    _$RecognitionMatchImpl _value,
    $Res Function(_$RecognitionMatchImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RecognitionMatch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? subjectId = null, Object? similarity = null}) {
    return _then(
      _$RecognitionMatchImpl(
        subjectId: null == subjectId
            ? _value.subjectId
            : subjectId // ignore: cast_nullable_to_non_nullable
                  as String,
        similarity: null == similarity
            ? _value.similarity
            : similarity // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RecognitionMatchImpl implements _RecognitionMatch {
  const _$RecognitionMatchImpl({
    required this.subjectId,
    required this.similarity,
  });

  factory _$RecognitionMatchImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecognitionMatchImplFromJson(json);

  @override
  final String subjectId;
  @override
  final double similarity;

  @override
  String toString() {
    return 'RecognitionMatch(subjectId: $subjectId, similarity: $similarity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecognitionMatchImpl &&
            (identical(other.subjectId, subjectId) ||
                other.subjectId == subjectId) &&
            (identical(other.similarity, similarity) ||
                other.similarity == similarity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, subjectId, similarity);

  /// Create a copy of RecognitionMatch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecognitionMatchImplCopyWith<_$RecognitionMatchImpl> get copyWith =>
      __$$RecognitionMatchImplCopyWithImpl<_$RecognitionMatchImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RecognitionMatchImplToJson(this);
  }
}

abstract class _RecognitionMatch implements RecognitionMatch {
  const factory _RecognitionMatch({
    required final String subjectId,
    required final double similarity,
  }) = _$RecognitionMatchImpl;

  factory _RecognitionMatch.fromJson(Map<String, dynamic> json) =
      _$RecognitionMatchImpl.fromJson;

  @override
  String get subjectId;
  @override
  double get similarity;

  /// Create a copy of RecognitionMatch
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecognitionMatchImplCopyWith<_$RecognitionMatchImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
