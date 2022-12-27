import 'package:flutter/material.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';

/// Cette méthode va générer une ligne qui possède en texte passé en paramètre, avec une étoile rouge
/// d'obligation ou non selon la valeur du booleen passé en paramètre
Widget texte(String text, bool obligatory) {
  return Row(
    children: [
      const Padding(padding: EdgeInsets.all(10.0)),
      Text(text, style: const TextStyle(decoration: TextDecoration.underline)),
      const Padding(padding: EdgeInsets.all(5.0)),
      if (obligatory)
        const Text(
          "*",
          style: TextStyle(color: Colors.red),
        ),
    ],
  );
}

/// Cette mèthode permet de générer un texte centrée de couleur passé en paramètre
Widget texteColored(String text, Color? colors){
  return Center(
    child: Text(text,
        style: TextStyle(
            fontWeight: FontWeight.bold,
            color: colors,
            decoration: TextDecoration.underline)),
  );
}

/// Cette méthode permet d'externalisée toute la partie d'affichage du nombre de place et prix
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