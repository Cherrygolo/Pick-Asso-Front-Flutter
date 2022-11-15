import 'package:flutter/material.dart';
import 'package:pickasso/Entity/student.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pickasso/Utils/colors.dart';
const supabaseUrl = 'https://ypvwtkhhwqvbgykwalyf.supabase.co';
const supabaseKey =
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inlwdnd0a2hod3F2Ymd5a3dhbHlmIiwicm9sZSI6ImFub24iLCJpYXQiOjE2Njc5MDMxOTIsImV4cCI6MTk4MzQ3OTE5Mn0.uoSYszrI9j1b8EZqiEQEvj7_Hxi9N7Sp7gvAKsOO0p4';


var userNameController = TextEditingController();
var mailController = TextEditingController();
var passwordController = TextEditingController();



class InscriptionPage extends StatelessWidget {
  const InscriptionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pick-Asso', 
      theme:
        ThemeData(primarySwatch: PICKASSO_PURPLE_MATERIAL_COLOR),
      home: const MyHomePage(title: 'Pick-Asso'),
    );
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

  SupabaseClient supabase = Supabase.instance.client;

//#region Register Method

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

//#endregion

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView (
        child : Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              InputField("Nom d'utilisateur", userNameController),
              InputField("Adresse Mail", mailController),
              InputField("Mot de passe", passwordController),
              RegisterButton(subscribeMethod: (){register();},)
            ],
          ),
        ),
      ),
    );
  }
}

//#region Custom Page Component

class InputField extends StatelessWidget {
  InputField(@required this.label, @required this.controller);

  final String label;
  final TextEditingController controller;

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
      child: const Text('Connexion'),
    );
  }
}

//#endregion