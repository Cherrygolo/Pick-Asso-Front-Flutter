// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'association.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Association _$AssociationFromJson(Map<String, dynamic> json) => Association(
      json['id'] as int,
      json['name'] as String,
      json['description'] as String,
      json['address'] as String,
      json['avatarId'] as String,
    )..isFollow = json['isFollow'] as bool?;

Map<String, dynamic> _$AssociationToJson(Association instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'address': instance.address,
      'avatarId': instance.avatarId,
      'isFollow': instance.isFollow,
    };
