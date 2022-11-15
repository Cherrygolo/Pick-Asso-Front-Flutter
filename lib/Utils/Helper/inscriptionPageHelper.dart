import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:pickasso/Utils/databaseUtils.dart';
import 'package:pickasso/main.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../Entity/student.dart';

class InscriptionPageHelper {

  static const supabaseUrl = databaseUtils.SUPABASE_URL;
  static const supabaseKey = databaseUtils.SUPABASE_KEY;

  var userNameController = TextEditingController();
  var mailController = TextEditingController();
  var passwordController = TextEditingController();

  SupabaseClient supabase = Supabase.instance.client;
  BuildContext context;

  InscriptionPageHelper(@required this.context);

  void register() async {
    if (! await checkUserMailAlreadyExist(mailController.text)) {
      try {
        final AuthResponse res = await supabase.auth.signUp(
          email: mailController.text,
          password: passwordController.text,
        );
        final studentData = await supabase
            .from("student")
            .insert({'mail' : mailController.text, 'username' : userNameController.text});
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const MyApp()),
        );
      } catch (e) {
        diplaySnackBar(e.toString());
      }
    } else {
      diplaySnackBar('Un compte avec cette adresse mail existe déjà');
    }
  }

  void diplaySnackBar (String msg ) {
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

  Future<bool> checkUserMailAlreadyExist(String currentMail) async  {
    List<Student> users = await getUser() as List<Student>;
    bool res = false;
    for (var element in users) {
      res |= currentMail == element.mail;
    }
    return res;
  }

  Future<List<Student>> getUser() async {
    final result = await supabase.from("student").select("*");
    List<Student> users = (result as List).map((user) => Student.fromJson(user)).toList();
    return users;
  }


}