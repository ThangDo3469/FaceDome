// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppUserImpl _$$AppUserImplFromJson(Map<String, dynamic> json) =>
    _$AppUserImpl(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      employeeCode: json['employeeCode'] as String,
      subjectId: json['subjectId'] as String,
      faceEnrolled: json['faceEnrolled'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$AppUserImplToJson(_$AppUserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullName': instance.fullName,
      'employeeCode': instance.employeeCode,
      'subjectId': instance.subjectId,
      'faceEnrolled': instance.faceEnrolled,
      'createdAt': instance.createdAt.toIso8601String(),
    };
