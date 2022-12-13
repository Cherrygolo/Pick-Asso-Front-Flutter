import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:pickasso/Entity/association.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';
import 'package:pickasso/Utils/databaseUtils.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../colors.dart';

class AssoHeader extends StatelessWidget {

  String assoName;

  VoidCallback editMethod;

  String assoImageId;

  AssoHeader(@required this.assoName, @required this.editMethod, @required this.assoImageId);

  @override
  Widget build(BuildContext context) {
    return Center(
      child : Container (
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(0),
          boxShadow: const [
            BoxShadow(
                color: Colors.grey,
                blurRadius: 5,
                spreadRadius: 1,
                offset: Offset(4, 4)
            ),
          ],
          color: Colors.white,
        ),
        child : Padding (
          padding: const EdgeInsets.fromLTRB(0,15, 0,15),
          child: Row (
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children : [
              Expanded(
                child: Column(
                  children : [
                    Text(
                        overflow: TextOverflow.clip,
                        this.assoName,
                        textScaleFactor: 3.5,
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: PICKASSO_RED_COLOR,
                          decoration: TextDecoration.underline,
                        )
                    ),
                    ElevatedButton(
                      style: BASE_BUTTON_STYLE,
                      onPressed: editMethod,
                      child: const Text('Editer'),
                    ),
                  ] ,
                ),
              ),
              Padding (padding: const EdgeInsets.fromLTRB(20,0, 0,0)),
              ClickableImage(100, 100, assoImageId),
              Padding (padding: const EdgeInsets.fromLTRB(20,0, 0,0)),
            ],
          ),
        ),


      ),

    );
  }
}

class DisplayInfoBlock extends StatelessWidget {

  DisplayInfoBlock(@required this.label, @required this.content);

  String label;
  String content;

  double textScaleFactor = 1.2;

  @override
  Widget build(BuildContext context) {
    return Column(

      children: [
         Padding(
           padding: const EdgeInsets.fromLTRB(15,15,15,15),
           child : Column (
            children: [
              Row (
                children: [
                  InfoLabel(label, textScaleFactor),
                  InfoContent(content, textScaleFactor)
                ],
              ),
            ],
           ),
        ),
        const Divider(
          color: PICKASSO_RED_COLOR,
          height: 10.0,
          thickness: 2.0,
        ),
      ],
    );
  }
}

class InfoLabel extends StatelessWidget {

  InfoLabel(@required this.label, @required this.textScale);

  String label;
  double textScale;

  Widget build (BuildContext context) {
    return
      Text(
        label + " : ",
        overflow: TextOverflow.clip,
        textScaleFactor: textScale,
        style: TextStyle(
          color: PICKASSO_RED_COLOR,
          fontWeight: FontWeight.bold,
        )
      );
  }
}

class InfoContent extends StatelessWidget {

  InfoContent(@required this.content, @required this.textScale);

  String content;
  double textScale;

  Widget build (BuildContext context) {
    return
      Expanded(
        child: Text(
            content ,
            overflow: TextOverflow.clip,
            textScaleFactor: textScale,
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            )
        ),
      );
  }
}




