import 'package:json_annotation/json_annotation.dart';

part 'Student.g.dart';

@JsonSerializable()
class Student{

  Student(this.id,this.username,this.password,this.avatardId);

  int id;
  String username;
  String password;
  int avatardId;

  factory Student.fromJson(Map<String, dynamic> json) => _$StudentFromJson(json);

  Map<String, dynamic> toJson() => _$StudentToJson(this);

}