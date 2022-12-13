import 'package:json_annotation/json_annotation.dart';

part 'themeAssociation.g.dart';

@JsonSerializable()
class ThemeAssociation{

  ThemeAssociation(this.idAsso,this.idTheme);

  int idAsso;
  int idTheme;

  factory ThemeAssociation.fromJson(Map<String, dynamic> json) =>
      _$ThemeAssociationFromJson(json);

  Map<String, dynamic> toJson() => _$ThemeAssociationToJson(this);
}