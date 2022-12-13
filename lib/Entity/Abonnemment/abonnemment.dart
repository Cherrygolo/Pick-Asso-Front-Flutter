import 'package:json_annotation/json_annotation.dart';

part 'abonnemment.g.dart';

@JsonSerializable()
class Abonnemment{

  Abonnemment(this.studentId,this.assoId);

  int studentId;
  int assoId;

  factory Abonnemment.fromJson(Map<String, dynamic> json) =>
      _$AbonnemmentFromJson(json);

  Map<String, dynamic> toJson() => _$AbonnemmentToJson(this);
}