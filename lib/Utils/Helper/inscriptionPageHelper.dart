


import 'package:flutter/widgets.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class InscriptionPageHelper {

  static const supabaseUrl = 'https://ypvwtkhhwqvbgykwalyf.supabase.co';
  static const supabaseKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inlwdnd0a2hod3F2Ymd5a3dhbHlmIiwicm9sZSI6ImFub24iLCJpYXQiOjE2Njc5MDMxOTIsImV4cCI6MTk4MzQ3OTE5Mn0.uoSYszrI9j1b8EZqiEQEvj7_Hxi9N7Sp7gvAKsOO0p4';

  var userNameController = TextEditingController();
  var mailController = TextEditingController();
  var passwordController = TextEditingController();

  SupabaseClient supabase = Supabase.instance.client;


  InscriptionPageHelper();

  void register() async {
    if (! await checkUserMailAlreadyExist(mailController.text)) {
      try {
        final AuthResponse res = await supabase.auth.signUp(
          email: mailController.text,
          password: passwordController.text,
        );
        final Session? session = res.session;
        final User? user = res.user;
        final studentData = await supabase
            .from("student")
            .insert({'mail' : mailController.text, 'username' : userNameController.text});

      } catch (e) {
        diplaySnackBar(e.toString());
      }
    } else {
      diplaySnackBar('Un compte avec cette adresse mail existe déjà');
    }
  }

  void diplaySnackBar (String msg) {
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