import 'package:json_annotation/json_annotation.dart';

part 'theme.g.dart';

@JsonSerializable()
class Themes{

  Themes(this.id,this.theme);

  int id;
  String theme;

  factory Themes.fromJson(Map<String, dynamic> json) =>
      _$ThemesFromJson(json);

  Map<String, dynamic> toJson() => _$ThemesToJson(this);
}