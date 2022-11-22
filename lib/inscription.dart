import 'package:flutter/material.dart';
import 'package:pickasso/Entity/student.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const supabaseUrl = 'https://ypvwtkhhwqvbgykwalyf.supabase.co';
const supabaseKey =
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inlwdnd0a2hod3F2Ymd5a3dhbHlmIiwicm9sZSI6ImFub24iLCJpYXQiOjE2Njc5MDMxOTIsImV4cCI6MTk4MzQ3OTE5Mn0.uoSYszrI9j1b8EZqiEQEvj7_Hxi9N7Sp7gvAKsOO0p4';

void main() async {
  await Supabase.initialize(url: supabaseUrl, anonKey: supabaseKey);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pick-Asso',
      theme:
          ThemeData(backgroundColor: const Color.fromRGBO(146, 99, 135, 100)),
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
  SupabaseClient supabase = Supabase.instance.client;

  void getUser() async {
    final result = await supabase.from("student").select("*");
    List<Student> users =
        (result as List).map((user) => Student.fromJson(user)).toList();
    users.forEach((element) => print(element.username));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            InputField("Nom d'utilisateur"),
            InputField("Adresse Mail"),
            InputField("Mot de passe"),
            RegisterButton()
          ],
        ),
      ),
    );
  }
}

class InputField extends StatelessWidget {
  InputField(@required this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 0, 0, 10),
                child: Text(
                  label + ' : ',
                  textScaleFactor: 1.2,
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              TextField(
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
  RegisterButton();

  final ButtonStyle flatButtonStyle = TextButton.styleFrom(
    minimumSize: Size(150, 50),
    backgroundColor: Color.fromARGB(1000, 250, 155, 70),
    padding: EdgeInsets.all(0),
  );

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: flatButtonStyle,
      onPressed: () {},
      child: Text(
        "Inscription",
        style: TextStyle(color: Colors.white),
      ),
    );
  }
}
