// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_scan_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AttendanceScanStateImpl _$$AttendanceScanStateImplFromJson(
  Map<String, dynamic> json,
) => _$AttendanceScanStateImpl(
  isProcessing: json['isProcessing'] as bool,
  statusMessage: json['statusMessage'] as String?,
  errorMessage: json['errorMessage'] as String?,
  matchedName: json['matchedName'] as String?,
  similarity: (json['similarity'] as num?)?.toDouble(),
  matchedAt: json['matchedAt'] == null
      ? null
      : DateTime.parse(json['matchedAt'] as String),
);

Map<String, dynamic> _$$AttendanceScanStateImplToJson(
  _$AttendanceScanStateImpl instance,
) => <String, dynamic>{
  'isProcessing': instance.isProcessing,
  'statusMessage': instance.statusMessage,
  'errorMessage': instance.errorMessage,
  'matchedName': instance.matchedName,
  'similarity': instance.similarity,
  'matchedAt': instance.matchedAt?.toIso8601String(),
};
