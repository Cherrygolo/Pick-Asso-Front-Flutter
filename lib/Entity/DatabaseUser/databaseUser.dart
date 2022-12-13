import 'package:json_annotation/json_annotation.dart';

part 'databaseUser.g.dart';

@JsonSerializable()
class DatabaseUser {

  DatabaseUser(this.id,this.mail);

  String id ;
  String mail;

  factory DatabaseUser.fromJson(Map<String, dynamic> json) =>
      _$DatabaseUserFromJson(json);

  Map<String, dynamic> toJson() => _$DatabaseUserToJson(this);
}