import 'package:json_annotation/json_annotation.dart';

part 'association.g.dart';

@JsonSerializable()
class Association {
  Association(this.id, this.name, this.description, this.address, this.avatarId);

  int id;
  String name;
  String description;
  String address;
  String avatarId;
  bool? isFollow;

  factory Association.fromJson(Map<String, dynamic> json) => _$AssociationFromJson(json);

  Map<String, dynamic> toJson() => _$AssociationToJson(this);
}
