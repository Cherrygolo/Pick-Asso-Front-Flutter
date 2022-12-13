// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'adresseGouv.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddresseGouv _$AddresseGouvFromJson(Map<String, dynamic> json) => AddresseGouv(
      json['label'] as String,
      (json['x'] as num).toDouble(),
      (json['y'] as num).toDouble(),
    );

Map<String, dynamic> _$AddresseGouvToJson(AddresseGouv instance) =>
    <String, dynamic>{
      'label': instance.label,
      'x': instance.x,
      'y': instance.y,
    };
