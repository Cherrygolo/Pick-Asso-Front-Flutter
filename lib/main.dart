
import 'package:flutter/material.dart';
import 'package:pickasso/Entity/Student.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


const supabaseUrl = 'https://ypvwtkhhwqvbgykwalyf.supabase.co';
const supabaseKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inlwdnd0a2hod3F2Ymd5a3dhbHlmIiwicm9sZSI6ImFub24iLCJpYXQiOjE2Njc5MDMxOTIsImV4cCI6MTk4MzQ3OTE5Mn0.uoSYszrI9j1b8EZqiEQEvj7_Hxi9N7Sp7gvAKsOO0p4';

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
      theme: ThemeData(
        backgroundColor: const Color.fromRGBO(146, 99, 135, 100)
      ),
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

  void getUser() async{
    final result = await supabase.from("student").select("*");
    List<Student> users = (result as List)
        .map((user) => Student.fromJson(user))
        .toList();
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            TextField(
              decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                        width: 3, color: Color.fromRGBO(250, 155, 70, 100)),
                    borderRadius: BorderRadius.circular(10),),
                enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                        width: 3, color: Color.fromRGBO(250, 155, 70, 100)),
                    borderRadius: BorderRadius.circular(10),),
                filled: true,
                fillColor: const Color.fromRGBO(218, 218, 218, 100),
                hintText: 'Username',
              ),
            ),
            TextField(
              decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                        width: 3, color: Color.fromRGBO(250, 155, 70, 100)),
                    borderRadius: BorderRadius.circular(10),),
                enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                        width: 3, color: Color.fromRGBO(250, 155, 70, 100)),
                    borderRadius: BorderRadius.circular(10),),
                filled: true,
                fillColor: const Color.fromRGBO(218, 218, 218, 100),
                hintText: 'Password',
              ),
            ),
            TextButton(
              style: ButtonStyle(
                overlayColor: MaterialStateProperty.resolveWith<Color?>(
                        (Set<MaterialState> states) {
                      return Colors.red; // Defer to the widget's default.
                    }
                ),
              ),
              onPressed: () { getUser(); },
              child: const Text('Connexion'),
            )
          ],
        ),
      ),
    );
  }
}
