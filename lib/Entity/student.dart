import 'package:json_annotation/json_annotation.dart';

part 'student.g.dart';

@JsonSerializable()
class Student {
  Student(this.id, this.username, this.userId, this.avatarId, this.mail,
      this.isAsso);

  int id;
  String username;
  String mail;
  String? userId;
  bool isAsso;
  String? avatarId;

  factory Student.fromJson(Map<String, dynamic> json) =>
      _$StudentFromJson(json);

  Map<String, dynamic> toJson() => _$StudentToJson(this);
}
