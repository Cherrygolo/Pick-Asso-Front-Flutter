
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';

enum TypeRecherche { nom, theme }

Widget textfieldName(TextEditingController enterText){
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Flexible(
        child: SizedBox(
          width: 350,
          height: 50,
          child: TextField(
            maxLines: 1,
            decoration: decorationTextField("Rechercher..."),
            controller: enterText,
          ),
        ),
      ),
    ],
  );
}