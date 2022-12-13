// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'associationInfo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssociationInfo _$AssociationInfoFromJson(Map<String, dynamic> json) =>
    AssociationInfo(
      json['id'] as int,
      json['infoName'] as String?,
      json['infoValue'] as String?,
      json['assoId'] as int,
    );

Map<String, dynamic> _$AssociationInfoToJson(AssociationInfo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'infoName': instance.infoName,
      'infoValue': instance.infoValue,
      'assoId': instance.assoId,
    };
