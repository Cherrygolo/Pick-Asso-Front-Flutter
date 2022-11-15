import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import '../../colors.dart';

class InputField extends StatelessWidget {
  InputField(@required this.label, @required this.controller, @required this.encryptedText);

  final String label;
  final TextEditingController controller;
  bool encryptedText;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        child: Padding (
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Padding (
                padding: const EdgeInsets.fromLTRB(0,0,0,10),
                child : Text(
                  label+' : ',
                  textScaleFactor: 1.2,
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              TextField(
                obscureText: encryptedText,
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
                  hintText: label,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RegisterButton extends StatelessWidget {

  final VoidCallback subscribeMethod;

  RegisterButton({super.key, required this.subscribeMethod});

  @override
  Widget build(BuildContext context) {
    return  ElevatedButton(
      onPressed: subscribeMethod,
      style: BASE_BUTTON_STYLE,
      child: const Text('Inscription'),
    );
  }
}

