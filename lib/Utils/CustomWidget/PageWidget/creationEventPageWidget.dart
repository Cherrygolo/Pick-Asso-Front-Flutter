import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cupertino_datetime_picker/flutter_cupertino_datetime_picker.dart';
import 'package:intl/intl.dart';
import 'dart:async';

Widget texte(String text, bool obligatoire) {
  return Row(
    children: [
      const Padding(padding: EdgeInsets.all(10.0)),
      Text(text, style: const TextStyle(decoration: TextDecoration.underline)),
      const Padding(padding: EdgeInsets.all(5.0)),
      if (obligatoire)
        const Text(
          "*",
          style: TextStyle(color: Colors.red),
        ),
    ],
  );
}

Widget textField(String hintText, double heigth, double width,
    TextEditingController controller, bool isDate, int nbLine) {
  return Row(
    children: [
      const Padding(padding: EdgeInsets.all(10.0)),
      Flexible(
        child: SizedBox(
          width: width,
          height: heigth,
          child: TextField(
            maxLines: nbLine,
            decoration: InputDecoration(
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    width: 3, color: Color.fromRGBO(250, 155, 70, 100)),
                borderRadius: BorderRadius.circular(10),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    width: 3, color: Color.fromRGBO(250, 155, 70, 100)),
                borderRadius: BorderRadius.circular(10),
              ),
              filled: true,
              fillColor: const Color.fromRGBO(218, 218, 218, 100),
              hintText: hintText,
              contentPadding: const EdgeInsets.all(10.0),
            ),
            controller: controller,
          ),
        ),
      ),
    ],
  );
}

Widget nbPlaceEtPrixText (){

  return Row(
    children: const [
      Padding(padding: EdgeInsets.all(10.0)),
      Text("Nombre de places :", style: TextStyle(decoration: TextDecoration.underline)),
      Padding(padding: EdgeInsets.all(5.0)),
      Text("Prix :", style: TextStyle(decoration: TextDecoration.underline)),
      Padding(padding: EdgeInsets.all(5.0)),
    ],
  );
}

Widget nbPlaceEtPrixTextField(TextEditingController nbPlaceController, TextEditingController prixController){
  return Row(
    children: [
      const Padding(padding: EdgeInsets.all(10.0)),
      Flexible(
        child: SizedBox(
          width: 40,
          height: 100,
          child: TextField(
            decoration: decorationTextField(),
            controller: nbPlaceController,
          ),
        ),
      ),
      const Padding(padding: EdgeInsets.all(10.0)),
      Flexible(
        child: SizedBox(
          width: 40,
          height: 100,
          child: TextField(
            decoration: decorationTextField(),
            controller: prixController,
          ),
        ),
      ),
    ],
  );

}

InputDecoration decorationTextField(){
  return InputDecoration(
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(
          width: 3, color: Color.fromRGBO(250, 155, 70, 100)),
      borderRadius: BorderRadius.circular(10),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(
          width: 3, color: Color.fromRGBO(250, 155, 70, 100)),
      borderRadius: BorderRadius.circular(10),
    ),
    filled: true,
    fillColor: const Color.fromRGBO(218, 218, 218, 100),
    contentPadding: const EdgeInsets.all(10.0),
  );
}