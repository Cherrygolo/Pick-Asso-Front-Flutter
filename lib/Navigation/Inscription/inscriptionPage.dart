import 'package:flutter/material.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';
import 'package:pickasso/Utils/CustomWidget/PageWidget/inscriptionPageWidget.dart';
import 'package:pickasso/Utils/Helper/inscriptionPageHelper.dart';

class InscriptionPage extends StatelessWidget {
  const InscriptionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomMaterialApp(MyHomePage(title: "Pick-Asso"));
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    var helper = InscriptionPageHelper(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              InputField("Nom d'utilisateur", helper.userNameController, false),
              InputField("Adresse Mail", helper.mailController, false),
              InputField("Mot de passe", helper.passwordController, true),
              InputField("Confirmation du mot de passe", helper.confirmPasswordController, true),
              RegisterButton(
                subscribeMethod: () {
                  helper.register();
                },
              )
            ],
          ),
        )
      ),
    );
  }
}
