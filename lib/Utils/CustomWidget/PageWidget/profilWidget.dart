import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../colors.dart';

class InfoDisplayer extends StatelessWidget {

  InfoDisplayer(@required this.label, @required this.content,
      @required this.textScale);

  String label;
  String content;
  double textScale;

  Widget build(BuildContext context) {
    return
      Column(
        children: [
          Text(
              label + " : ",
              overflow: TextOverflow.clip,
              textScaleFactor: textScale,
              style: TextStyle(
                color: PICKASSO_RED_COLOR,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
              )
          ),
          Text(
              content,
              overflow: TextOverflow.clip,
              textScaleFactor: textScale,
              style: TextStyle(
                fontWeight: FontWeight.bold,
              )
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 10, 0, 0),
          ),
        ],
      );
  }
}

class InputField extends StatelessWidget {
  InputField(@required this.controller,  @required this.label, @required this.content, @required this.textScale );

  final String content;
  final TextEditingController controller;
  final String label;
  double textScale;

  @override
  Widget build(BuildContext context) {
    controller.text = content;
    return Column(
      children: [Padding (
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Text(
                label + " : ",
                overflow: TextOverflow.clip,
                textScaleFactor: textScale,
                style: TextStyle(
                  color: PICKASSO_RED_COLOR,
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.underline,
                )
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 10, 0, 0),
            ),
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
    ]
    );
  }
}
