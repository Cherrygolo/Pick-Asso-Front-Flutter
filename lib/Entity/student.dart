import 'package:json_annotation/json_annotation.dart';

part 'student.g.dart';

@JsonSerializable()
class Student{

  Student(this.id,this.username,this.avatarId,this.mail);

  int id;
  String username;
  String mail;
  int avatarId;

  factory Student.fromJson(Map<String, dynamic> json) => _$StudentFromJson(json);

  Map<String, dynamic> toJson() => _$StudentToJson(this);

}