import 'package:json_annotation/json_annotation.dart';

part 'student.g.dart';

@JsonSerializable()
class Student {
  Student(
      this.id, this.username, this.userId, this.avatarId, this.mail, this.role);

  int id;
  String username;
  String mail;
  String? userId;
  int? role;
  String? avatarId;

  factory Student.fromJson(Map<String, dynamic> json) =>
      _$StudentFromJson(json);

  Map<String, dynamic> toJson() => _$StudentToJson(this);
}
