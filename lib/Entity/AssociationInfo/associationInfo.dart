import 'package:json_annotation/json_annotation.dart';

part 'associationInfo.g.dart';

@JsonSerializable()
class AssociationInfo {
  AssociationInfo(this.id, this.infoName, this.infoValue, this.assoId);

  int id;
  String? infoName;
  String? infoValue;
  int assoId;

  factory AssociationInfo.fromJson(Map<String, dynamic> json) => _$AssociationInfoFromJson(json);

  Map<String, dynamic> toJson() => _$AssociationInfoToJson(this);
}