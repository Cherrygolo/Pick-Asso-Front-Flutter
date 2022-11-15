// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Student _$StudentFromJson(Map<String, dynamic> json) => Student(
      json['id'] as int,
      json['username'] as String,
      json['avatarId'] as int,
      json['userId'] as String,
    );

Map<String, dynamic> _$StudentToJson(Student instance) => <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'avatarId': instance.avatarId,
      'userId': instance.userId,
    };
