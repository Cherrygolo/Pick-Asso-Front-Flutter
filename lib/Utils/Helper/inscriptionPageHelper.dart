import 'package:flutter/material.dart';
import 'package:pickasso/Utils/databaseUtils.dart';
import 'package:pickasso/main.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../Entity/Student/student.dart';

class InscriptionPageHelper {

  //#region BDD Acces

  static const supabaseUrl = databaseUtils.SUPABASE_URL;
  static const supabaseKey = databaseUtils.SUPABASE_KEY;
  SupabaseClient supabase = Supabase.instance.client;

  //#endregion

  //#region InputFieldController

  var userNameController = TextEditingController();
  var mailController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();

  //#endregion

  BuildContext context;

  InscriptionPageHelper(@required this.context);


  /// Creer un utilisateur en base
  ///
  /// * Affiche un message d'erreur dans le cos ou des champs ne sont pas remplis
  /// * Affiche un message d'erreur dans le cas ou l'adresse mail saisie par un utilisateur est déjà associée à un compte
  /// * Affiche un message d'erreur dans le cas ou les deux mots de passe saisie par l'utilisateur ne sont pas égaux
  void register() async {
    if (_pageFieldsAreEmpty()) {
      _diplaySnackBar('Veuillez remplir les champs du formulaire.');
    } else {
      if (passwordController.text != confirmPasswordController.text) {
        _diplaySnackBar('Veuillez saisir des mots de passe similaire  .');
      } else if (! await _checkUserMailAlreadyExist(mailController.text)) {
        try {
          final AuthResponse res = await supabase.auth.signUp(
            email: mailController.text,
            password: passwordController.text,
          );
          final studentData = await supabase
              .from("student")
              .insert({'mail' : mailController.text, 'username' : userNameController.text, 'userId' : res.user!.id});
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MyApp()),
          );
        } catch (e) {
          _diplaySnackBar(e.toString());
        }
      } else {
        _diplaySnackBar('Un compte avec cette adresse mail existe déjà');
      }
    }
  }

  //#region Private Methods

  void _diplaySnackBar (String msg ) {
    final scaffold = ScaffoldMessenger.of(context);
    scaffold.showSnackBar(
      SnackBar(
        content: Text(
          msg,
          style: const TextStyle(color: Colors.red),
        ),
      ),
    );
  }

  Future<bool> _checkUserMailAlreadyExist(String currentMail) async  {
    List<Student> users = await _getUser() as List<Student>;
    bool res = false;
    for (var element in users) {
      res |= currentMail == element.mail;
    }
    return res;
  }

  Future<List<Student>> _getUser() async {
    final result = await supabase.from("student").select("*");
    List<Student> users = (result as List).map((user) => Student.fromJson(user)).toList();
    return users;
  }

  bool _pageFieldsAreEmpty() {
    return userNameController.text == "" || passwordController.text == "" || mailController.text == "";
  }

  //#endregion


}