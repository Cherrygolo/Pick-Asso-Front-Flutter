import 'dart:ffi';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pickasso/Entity/association.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';
import 'package:pickasso/Utils/colors.dart';


Widget AssoEtuHeader(Association myAsso){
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
            Column(
              children : [
                Text(
                    myAsso.name,
                    textScaleFactor: 3.5,
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      color: PICKASSO_RED_COLOR,
                      decoration: TextDecoration.underline,
                    )
                ),
                if(myAsso.isFollow != null && myAsso.isFollow!)
                  ElevatedButton(
                    style: DANGER_BUTTON_STYLE,
                    onPressed: () {},
                    child: const Text('Se désabonner'),
                  ),
                if(myAsso.isFollow == null || !myAsso.isFollow!)
                  ElevatedButton(
                    style: BASE_BUTTON_STYLE,
                    onPressed: () {},
                    child: const Text('S\'abonner'),
                  ),
              ] ,
            ),
            const Padding (padding: EdgeInsets.fromLTRB(20,0, 0,0)),
            ClickableImage(100, 100, myAsso.avatarId),
          ],
        ),
      ),
    ),
  );
}
