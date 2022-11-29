import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';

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

Widget texteColored(String text, Color? colors){
  return Center(
    child: Text(text,
        style: TextStyle(
            fontWeight: FontWeight.bold,
            color: colors,
            decoration: TextDecoration.underline)),
  );
}

Widget nbPlaceEtPrixText (TextEditingController nbPlaceController, TextEditingController prixController){

  return Row(

    children: [
      const Padding(padding: EdgeInsets.all(10.0)),
      Flexible(
        child: Column(
          children: [
            const Text("Nombre de places :", style: TextStyle(decoration: TextDecoration.underline)),
            const Padding(padding: EdgeInsets.all(5.0)),
            SizedBox(
              width: 100,
              child: TextField(
                keyboardType: TextInputType.number,
                decoration: decorationTextField(),
                controller: nbPlaceController,
              ),
            ),
          ],
        ),
      ),
      Column(
        children: [
          const Text("Prix :", style: TextStyle(decoration: TextDecoration.underline)),
          const Padding(padding: EdgeInsets.all(5.0)),

          Row(
            children: [
              const Padding(padding: EdgeInsets.all(10.0)),
              SizedBox(
                width: 100,
                child: TextField(
                  keyboardType: TextInputType.number,
                  decoration: decorationTextField(),
                  controller: prixController,
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}