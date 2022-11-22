import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:pickasso/Entity/association.dart';
import 'package:pickasso/Utils/databaseUtils.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../colors.dart';

class AssoHeader extends StatelessWidget {

  String assoName;

  VoidCallback saveMethod;

  AssoHeader(@required this.assoName, @required this.saveMethod);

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
         child : Row (
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children : [
            Column(
              children : [
                Text(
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
                  onPressed: saveMethod,
                  child: const Text('Sauvegarder'),
                ),
              ] ,
            ),
            Text ("Japan")
          ],
        ),

      ),

      );
  }
}

class DisplayInfoBlock extends StatelessWidget {

  DisplayInfoBlock(@required this.label, @required this.content, @required this.controller);

  String label;
  String content;
  TextEditingController controller;


  double textScaleFactor = 1.2;

  @override
  Widget build(BuildContext context) {
    return Column(

      children: [
         Padding(
           padding: const EdgeInsets.fromLTRB(0,15, 0,15),
           child : Column (
            children: [
              Row (
                children: [
                  InfoLabel(label, textScaleFactor),
                  InfoContent(content, controller)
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

class NewInfoBloc extends StatelessWidget {

  TextEditingController labelController;
  TextEditingController valueController;

  NewInfoBloc(@required this.labelController, @required this.valueController);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(0,15,0,15),
          child : Column (
            children: [
              Row (
                children: [
                  Expanded(
                      child: InputField(labelController, "")
                  ),
                  Text(":"),
                  Expanded(
                      child: InputField(valueController, "")
                  ),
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

  InfoContent(@required this.content, @required this.controller);

  String content;
  TextEditingController controller;

  Widget build (BuildContext context) {
    return
      Expanded(
        child: InputField(controller, content)
      );
  }
}

class InputField extends StatelessWidget {
  InputField(@required this.controller, @required this.content);

  final String content;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    controller.text = content;
    return GestureDetector(
      child: Container(
        child: Padding (
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              TextField(
                minLines: 1,
                maxLines: 500,
                controller: controller,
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
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AddInfoButton extends StatelessWidget {

  AddInfoButton(@required this.addMethod);

  VoidCallback addMethod;


  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.fromLTRB(15,15,15,15),
        child : ElevatedButton(
          onPressed: addMethod,
          child: Icon(Icons.add_sharp , color: Colors.white),
          style: ElevatedButton.styleFrom(
            shape: CircleBorder(),
            padding: EdgeInsets.all(20),
            backgroundColor: PICKASSO_MATERIAL_COLOR_ORANGE, // <-- Button color
          ),
        ),
    );
  }

}


