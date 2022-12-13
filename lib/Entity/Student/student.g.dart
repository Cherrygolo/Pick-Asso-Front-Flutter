// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Student _$StudentFromJson(Map<String, dynamic> json) => Student(
      json['id'] as int,
      json['username'] as String,
      json['mail'] as String,
      json['userId'] as String?,
      json['assoId'] as String?,
      json['isAsso'] as bool,
      json['avatarId'] as String?,
    );

Map<String, dynamic> _$StudentToJson(Student instance) => <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'mail': instance.mail,
      'userId': instance.userId,
      'assoId': instance.assoId,
      'isAsso': instance.isAsso,
      'avatarId': instance.avatarId,
    };
