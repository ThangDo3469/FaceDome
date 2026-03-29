// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recognition_match.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RecognitionMatchImpl _$$RecognitionMatchImplFromJson(
  Map<String, dynamic> json,
) => _$RecognitionMatchImpl(
  subjectId: json['subjectId'] as String,
  similarity: (json['similarity'] as num).toDouble(),
);

Map<String, dynamic> _$$RecognitionMatchImplToJson(
  _$RecognitionMatchImpl instance,
) => <String, dynamic>{
  'subjectId': instance.subjectId,
  'similarity': instance.similarity,
};
