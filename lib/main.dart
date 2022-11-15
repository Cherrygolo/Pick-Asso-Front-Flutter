import 'package:flutter/material.dart';
import 'package:pickasso/Entity/student.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pickasso/Utils/colors.dart';

const supabaseUrl = 'https://ypvwtkhhwqvbgykwalyf.supabase.co';
const supabaseKey =
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inlwdnd0a2hod3F2Ymd5a3dhbHlmIiwicm9sZSI6ImFub24iLCJpYXQiOjE2Njc5MDMxOTIsImV4cCI6MTk4MzQ3OTE5Mn0.uoSYszrI9j1b8EZqiEQEvj7_Hxi9N7Sp7gvAKsOO0p4';

void main() async {
  await Supabase.initialize(url: supabaseUrl, anonKey: supabaseKey);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pick-Asso',
      theme: ThemeData(primarySwatch: PICKASSO_PURPLE_MATERIAL_COLOR),
      home: const MyHomePage(title: 'Connexion'),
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
  TextEditingController emailAddressController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool _submitted = false;

  void getUser() async {
    print(
        "emailAddress : ${emailAddressController.text}, password : ${passwordController.text}");
    try {
      final resultAuth = await supabase.auth.signInWithPassword(
          email: emailAddressController.text,
          password: passwordController.text);

      if (resultAuth.user == null) {
        print("ERROR user not found");
        return;
      } else {
        print("SUCESS user found");
      }

      print(resultAuth.user);

      final resultStudent = await supabase
          .from("student")
          .select()
          .eq("userId", resultAuth.user?.id)
          .single();
      print("user : ${resultStudent}");

      print(
          "SUCESS Auth username : ${Student.fromJson(resultStudent).username}");
    } on Exception catch (ex) {
      print("ERROR : ${ex.toString()}");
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
        child: SingleChildScrollView(
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Container(
                  child: new Image.asset('assets/logoIconv2.png'),
                  alignment: Alignment.center,
                ),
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
                      hintText: 'Adresse email',
                    ),
                    controller: emailAddressController,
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
                      hintText: 'Mot de passe',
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
              ]),
        ),
      ),
    );
  }
}
