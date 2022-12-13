// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Event _$EventFromJson(Map<String, dynamic> json) => Event(
      json['eventid'] as int,
      json['name'] as String,
      json['description'] as String,
      (json['prix'] as num).toDouble(),
      json['nbplace'] as int,
      json['illustrationid'] as String,
      json['datetime'] as String,
      json['assoId'] as int,
    )
      ..dateTimeParse = json['dateTimeParse'] == null
          ? null
          : DateTime.parse(json['dateTimeParse'] as String)
      ..assoName = json['assoName'] as String?
      ..assoAvatarId = json['assoAvatarId'] as String?;

Map<String, dynamic> _$EventToJson(Event instance) => <String, dynamic>{
      'eventid': instance.eventid,
      'name': instance.name,
      'description': instance.description,
      'prix': instance.prix,
      'nbplace': instance.nbplace,
      'illustrationid': instance.illustrationid,
      'datetime': instance.datetime,
      'assoId': instance.assoId,
      'dateTimeParse': instance.dateTimeParse?.toIso8601String(),
      'assoName': instance.assoName,
      'assoAvatarId': instance.assoAvatarId,
    };
