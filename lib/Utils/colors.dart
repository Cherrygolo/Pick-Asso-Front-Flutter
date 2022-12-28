import 'package:flutter/material.dart';

/// Class qui permet de regrouper toute les couleurs de l'application
/// Pour avoir une linéarité de l'application


const PICKASSO_PURPLE_COLOR = Color.fromARGB(100, 146, 99, 135);
const PICKASSO_ORANGE_COLOR = Color.fromARGB(100, 250, 155, 70);
const PICKASSO_RED_COLOR = Color.fromARGB(1000, 166, 74, 77);
const PICKASSS_BEIGE_COLOR = Color.fromARGB(1000, 255, 244, 226);
final PICKASSO_PURPLE_MATERIAL_COLOR = CustomMaterialColor(
    PICKASSO_PURPLE_COLOR.red,
    PICKASSO_PURPLE_COLOR.green,
    PICKASSO_PURPLE_COLOR.blue)
    .mdColor;
final PICKASSO_MATERIAL_COLOR_ORANGE = CustomMaterialColor(
    PICKASSO_ORANGE_COLOR.red,
    PICKASSO_ORANGE_COLOR.green,
    PICKASSO_ORANGE_COLOR.blue)
    .mdColor;

final BASE_BUTTON_STYLE = ElevatedButton.styleFrom(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12), // <-- Radius
    ),
    backgroundColor: PICKASSO_MATERIAL_COLOR_ORANGE);

final DANGER_BUTTON_STYLE = ElevatedButton.styleFrom(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12), // <-- Radius
    ),
    backgroundColor: PICKASSO_RED_COLOR);

class CustomMaterialColor {
  final int r;
  final int g;
  final int b;

  CustomMaterialColor(this.r, this.g, this.b);

  MaterialColor get mdColor {
    Map<int, Color> color = {
      50: Color.fromRGBO(r, g, b, .1),
      100: Color.fromRGBO(r, g, b, .2),
      200: Color.fromRGBO(r, g, b, .3),
      300: Color.fromRGBO(r, g, b, .4),
      400: Color.fromRGBO(r, g, b, .5),
      500: Color.fromRGBO(r, g, b, .6),
      600: Color.fromRGBO(r, g, b, .7),
      700: Color.fromRGBO(r, g, b, .8),
      800: Color.fromRGBO(r, g, b, .9),
      900: Color.fromRGBO(r, g, b, 1),
    };
    return MaterialColor(Color.fromRGBO(r, g, b, 1).value, color);
  }
}
