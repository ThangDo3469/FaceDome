// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AttendanceRecordImpl _$$AttendanceRecordImplFromJson(
  Map<String, dynamic> json,
) => _$AttendanceRecordImpl(
  id: json['id'] as String,
  userId: json['userId'] as String,
  userName: json['userName'] as String,
  similarity: (json['similarity'] as num).toDouble(),
  capturedAt: DateTime.parse(json['capturedAt'] as String),
  checkInLatitude: (json['checkInLatitude'] as num?)?.toDouble(),
  checkInLongitude: (json['checkInLongitude'] as num?)?.toDouble(),
);

Map<String, dynamic> _$$AttendanceRecordImplToJson(
  _$AttendanceRecordImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'userName': instance.userName,
  'similarity': instance.similarity,
  'capturedAt': instance.capturedAt.toIso8601String(),
  'checkInLatitude': instance.checkInLatitude,
  'checkInLongitude': instance.checkInLongitude,
};
