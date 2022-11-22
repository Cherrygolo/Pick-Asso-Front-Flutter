import 'package:json_annotation/json_annotation.dart';

part 'association.g.dart';

@JsonSerializable()
class Association {
  Association(this.id, this.name, this.description, this.address, this.avatarid);

  int? id;
  String? name;
  String? description;
  String? address;
  String? avatarid;


  factory Association.fromJson(Map<String, dynamic> json) => _$AssociationFromJson(json);

  Map<String, dynamic> toJson() => _$AssociationToJson(this);
}