import 'package:flutter/material.dart';
import 'package:pickasso/Entity/Student.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const supabaseUrl = 'https://ypvwtkhhwqvbgykwalyf.supabase.co';
const supabaseKey =
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inlwdnd0a2hod3F2Ymd5a3dhbHlmIiwicm9sZSI6ImFub24iLCJpYXQiOjE2Njc5MDMxOTIsImV4cCI6MTk4MzQ3OTE5Mn0.uoSYszrI9j1b8EZqiEQEvj7_Hxi9N7Sp7gvAKsOO0p4';

const PICKASSO_PURPLE_COLOR = Color.fromARGB(100, 146, 99, 135);
const PICKASSO_ORANGE_COLOR = Color.fromARGB(100, 250, 155, 70);
final PICKASSO_PURPLE_MATERIAL_COLOR = CustomMaterialColor(
        PICKASSO_PURPLE_COLOR.red,
        PICKASSO_PURPLE_COLOR.green,
        PICKASSO_PURPLE_COLOR.blue)
    .mdColor;
final PICKASSO_MATERIAL_COLOR_ORANGE = CustomMaterialColor(
        PICKASSO_ORANGE_COLOR.red,
        PICKASSO_ORANGE_COLOR.green,
        PICKASSO_ORANGE_COLOR.blue)
    .mdColor;

final BASE_BUTTON_STYLE = ElevatedButton.styleFrom(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12), // <-- Radius
    ),
    backgroundColor: PICKASSO_MATERIAL_COLOR_ORANGE);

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
      theme: ThemeData(primarySwatch: PICKASSO_PURPLE_MATERIAL_COLOR),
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
                getUser();
              },
              style: BASE_BUTTON_STYLE,
              child: const Text('Connexion'),
            )
          ],
        ),
      ),
    );
  }
}

class CustomMaterialColor {
  final int r;
  final int g;
  final int b;

  CustomMaterialColor(this.r, this.g, this.b);

  MaterialColor get mdColor {
    Map<int, Color> color = {
      50: Color.fromRGBO(r, g, b, .1),
      100: Color.fromRGBO(r, g, b, .2),
      200: Color.fromRGBO(r, g, b, .3),
      300: Color.fromRGBO(r, g, b, .4),
      400: Color.fromRGBO(r, g, b, .5),
      500: Color.fromRGBO(r, g, b, .6),
      600: Color.fromRGBO(r, g, b, .7),
      700: Color.fromRGBO(r, g, b, .8),
      800: Color.fromRGBO(r, g, b, .9),
      900: Color.fromRGBO(r, g, b, 1),
    };
    return MaterialColor(Color.fromRGBO(r, g, b, 1).value, color);
  }
}
