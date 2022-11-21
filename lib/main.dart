import 'package:flutter/material.dart';
import 'package:pickasso/Entity/student.dart';
import 'package:pickasso/Navigation/filActualitePage.dart';
import 'package:pickasso/Navigation/creationEventPage.dart';
import 'package:pickasso/Utils/databaseUtils.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pickasso/Utils/colors.dart';

import 'Utils/CustomWidget/commonWidget.dart';
import 'inscription.dart';

const supabaseUrl = databaseUtils.SUPABASE_URL;
const supabaseKey = databaseUtils.SUPABASE_KEY;

void main() async {
  await Supabase.initialize(url: supabaseUrl, anonKey: supabaseKey);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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
  SupabaseClient supabase = Supabase.instance.client;
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void getUser() async {
   /* print(
        "username : ${usernameController.text}, password : ${passwordController.text}");*/
    final result = await supabase.from("student").select("*");
    List<Student> users =
        (result as List).map((user) => Student.fromJson(user)).toList();
    for (var element in users) {
      print(element.username);
    }
  }

  void goToFilActualite(){
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CreationEvent(title: "Création d'évenement")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.title),
        //backgroundColor: Color.fromARGB(255, 146, 99, 135),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 10,
              ),
              child: TextField(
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
                  hintText: 'Username',
                ),
                controller: usernameController,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 10,
              ),
              child: TextField(
                obscureText: true,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                        width: 3, color: PICKASSO_ORANGE_COLOR),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                        width: 3, color: PICKASSO_ORANGE_COLOR),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  filled: true,
                  fillColor: const Color.fromRGBO(218, 218, 218, 100),
                  hintText: 'Password',
                ),
                controller: passwordController,
              ),
            ),
            ElevatedButton(
              onPressed: () {
                goToFilActualite();
              },
              style: BASE_BUTTON_STYLE,
              child: const Text('Connexion'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const InscriptionPage()),
                );
              },
              style: BASE_BUTTON_STYLE,
              child: const Text('Inscription'),
            )
          ],
        ),
      ),
    );
  }
}

