import 'package:json_annotation/json_annotation.dart';

part 'event.g.dart';

@JsonSerializable()
class Event {
  Event(this.eventid, this.name, this.description, this.prix, this.nbplace,
      this.illustrationid, this.datetime);

  int eventid;
  String name;
  String description;
  double prix;
  int nbplace;
  String illustrationid;
  DateTime datetime;

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);

  Map<String, dynamic> toJson() => _$EventToJson(this);
}
