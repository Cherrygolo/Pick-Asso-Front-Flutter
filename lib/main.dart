import 'package:flutter/material.dart';
import 'package:pickasso/Entity/student.dart';
import 'package:pickasso/connexion_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pickasso/Utils/colors.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const supabaseUrl = 'https://ypvwtkhhwqvbgykwalyf.supabase.co';
const supabaseKey =
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inlwdnd0a2hod3F2Ymd5a3dhbHlmIiwicm9sZSI6ImFub24iLCJpYXQiOjE2Njc5MDMxOTIsImV4cCI6MTk4MzQ3OTE5Mn0.uoSYszrI9j1b8EZqiEQEvj7_Hxi9N7Sp7gvAKsOO0p4';

void main() async {
  // Initialisation de la connexion à Supabase pour utiliser la bdd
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

class AuthentificationForm extends StatefulWidget {
  const AuthentificationForm({Key? key}) : super(key: key);

  @override
  _AuthentificationFormState createState() => _AuthentificationFormState();
}

class _AuthentificationFormState extends State<AuthentificationForm> {
  final SupabaseClient supabase = Supabase.instance.client;
  final _formKey = GlobalKey<FormState>();

  String emailAddress = "";
  String password = "";
  String globalErrorMsg = "";

  @override
  Widget build(BuildContext context) {
    /* Rafraichissement de la page de connexion en temps réel
    au fur et à mesure des tentative de connexion*/
    return BlocProvider(
      create: (context) => ConnexionCubit(),
      child: BlocBuilder<ConnexionCubit, ConnexionState>(
        builder: (context, state) {
          if (state is ConnexionNotEtablished) {
            return Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.always,
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      child: new Image.asset('assets/logoIconv2.png'),
                      alignment: Alignment.center,
                    ),
                    // Affichage des éventuels messages d'erreurs liés à la connexion
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                      child: Text(
                        state.globalErrorMsg,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.clip, // insert new lines
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.red),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 10,
                      ),
                      child: TextFormField(
                        // The validator receives the text that the user has entered.
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                                width: 3,
                                color: Color.fromRGBO(250, 155, 70, 100)),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                                width: 3,
                                color: Color.fromRGBO(250, 155, 70, 100)),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          filled: true,
                          fillColor: const Color.fromRGBO(218, 218, 218, 100),
                          hintText: 'Adresse email',
                        ),
                        onSaved: (value) {
                          emailAddress = value!;
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Veuillez saisir votre adresse email";
                          }
                          return null;
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 10,
                      ),
                      child: TextFormField(
                        // The validator receives the text that the user has entered.
                        obscureText: true,
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                                width: 3,
                                color: Color.fromRGBO(250, 155, 70, 100)),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                                width: 3,
                                color: Color.fromRGBO(250, 155, 70, 100)),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          filled: true,
                          fillColor: const Color.fromRGBO(218, 218, 218, 100),
                          hintText: 'Mot de passe',
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Veuillez saisir votre mot de passe.";
                          }
                          return null;
                        },
                        onSaved: (value) {
                          password = value!;
                        },
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _formKey.currentState?.save();
                          connectUser(emailAddress, password, context);
                        }
                      },
                      style: BASE_BUTTON_STYLE,
                      child: const Text('Connexion'),
                    ),
                  ]),
            );
          } else if (state is ConnexionSuccess) {
            print(state.connectedStudent);
            return Text(
                "Utilisateur ${state.connectedStudent?.username} connecté avec succès !");
            // Rediriger vers le fil d'actualité
          } else {
            return Text(
                "Une erreur est survenu. Essayez de redémarrer l'application");
          }
        },
      ),
    );
  }

  showLoadingAnimation(BuildContext context) {
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return Center(
            child: CircularProgressIndicator(),
          );
        });
  }

  removeLoadingAnimation(BuildContext context) {
    Navigator.of(context).pop();
  }

  void connectUser(
      String emailAddress, String password, BuildContext context) async {
    print("emailAddress : ${emailAddress}, password : ${password}");
    try {
      showLoadingAnimation(context);

      // Recherche d'un utilisateur correspondant aux identifiants
      final resultAuth = await supabase.auth
          .signInWithPassword(email: emailAddress, password: password);

      if (resultAuth.user == null) {
        globalErrorMsg =
            "Aucun utilisateur ne correspond aux identifiants donnés.";
        removeLoadingAnimation(context);
        return;
      } else {
        print("SUCESS user found");
        removeLoadingAnimation(context);
      }

      // Si un utilisateur est trouvé, on récupère les informations de son profil
      final resultStudent = await supabase
          .from("student")
          .select()
          .eq("userId", resultAuth.user?.id)
          .single();
      print("username correspondant : ${resultStudent}");

      Student studentFound = Student.fromJson(resultStudent);

      print("SUCESS Auth username : ${studentFound.username}");

      context.read<ConnexionCubit>().connexionSucceed(studentFound);
      //context.read<ConnexionCubit>().errorFound("");

    } on AuthException catch (ex) {
      switch (ex.message) {
        case "Invalid login credentials":
          {
            context
                .read<ConnexionCubit>()
                .errorFound("Identifiants incorrects");
            removeLoadingAnimation(context);
          }
          break;
        case "Email not confirmed":
          {
            context.read<ConnexionCubit>().errorFound(
                "Veuillez confirmer votre adresse email avant de vous connecter.");
            removeLoadingAnimation(context);
          }
          break;
        default:
          {
            context.read<ConnexionCubit>().errorFound("${ex.message}");
            removeLoadingAnimation(context);
          }
          break;
      }
    } on Exception catch (ex) {
      print("ERROR : ${ex.toString()}");
    }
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
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.title),
        //backgroundColor: Color.fromARGB(255, 146, 99, 135),
      ),
      body: const Center(
        child: SingleChildScrollView(
          child: AuthentificationForm(),
        ),
      ),
    );
  }
}
