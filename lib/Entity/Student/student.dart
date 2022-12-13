import 'package:json_annotation/json_annotation.dart';

part 'student.g.dart';

@JsonSerializable()
class Student {
  Student(
    this.id,
    this.username,
    this.mail,
    this.userId,
    this.assoId,
    this.isAsso,
    this.avatarId,
  );

  int id;
  String username;
  String mail;
  String? userId;
  String? assoId;
  bool isAsso;
  String? avatarId;

  factory Student.fromJson(Map<String, dynamic> json) =>
      _$StudentFromJson(json);

  Map<String, dynamic> toJson() => _$StudentToJson(this);
}
