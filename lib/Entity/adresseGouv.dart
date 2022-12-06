import 'package:json_annotation/json_annotation.dart';

part 'adresseGouv.g.dart';


@JsonSerializable()
class AddresseGouv  {

  final String label;
  final double x;
  final double y;

  AddresseGouv(this.label, this.x, this.y);

  factory AddresseGouv.fromJson(Map<String, dynamic> json) =>
      _$AddresseGouvFromJson(json);

  Map<String, dynamic> toJson() => _$AddresseGouvToJson(this);

}