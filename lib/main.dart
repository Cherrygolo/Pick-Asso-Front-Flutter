import 'package:flutter/material.dart';
import 'package:pickasso/Entity/Student/student.dart';
import 'package:pickasso/Bloc/Authentification/authentication_cubit.dart';
import 'package:pickasso/Navigation/DescriptionAsso/asso_DescriptionAsso.dart';
import 'package:pickasso/Utils/databaseUtils.dart';
import 'package:pickasso/Navigation/FilActualite/filActualitePage.dart';
import 'package:pickasso/Navigation/Inscription/inscriptionPage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pickasso/Utils/colors.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Bloc/DescriptionAsso/description_asso_cubit.dart';

import 'Utils/CustomWidget/commonWidget.dart';
import 'Utils/InternetConnectionChecker.dart';

const supabaseUrl = databaseUtils.SUPABASE_URL;
const supabaseKey = databaseUtils.SUPABASE_KEY;

const NO_INTERNET_CO_ACCESS_MSG = "Pas d'accès internet";
const NO_USER_MATCH_CREDENTIALS_MSG =
    "Aucun utilisateur ne correspond aux identifiants donnés.";
const NEED_EMAIL_CONFIRMATION_MSG =
    "Veuillez confirmer votre adresse email avant de vous connecter.";
const NO_ASSOCIATION_FOUND_FOR_USER =
    "Aucune association n'est liée à votre utilisateur. Veuillez contacter un administrateur.";

void main() async {
  // Initialisation de la connexion à Supabase pour utiliser la bdd
  await Supabase.initialize(url: supabaseUrl, anonKey: supabaseKey);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomMaterialApp(const MyHomePage(title: "Pick-Asso"));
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

    return BlocBuilder<AuthenticationCubit, AuthenticationState>(
      builder: (context, state) {
        if (state.status.isNotEtablished) {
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
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: [
                        if (state.globalErrorMsg != "")
                          WidgetSpan(child: getErrorIcon(state.globalErrorMsg)),
                        TextSpan(
                          text: state.globalErrorMsg,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, color: Colors.red),
                        ),
                      ],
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
                        emailAddress = (value!).trim();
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
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => InscriptionPage()),
                      );
                    },
                    style: BASE_BUTTON_STYLE,
                    child: const Text('Inscription'),
                  ),
                ]),
          );
        } else if (state.status.isEtablished) {
          /* Si un utilisateur est déjà connecté, il est redirigé directement
          * vers son fil d'actualité*/
          if (state.connectedStudent != null) {
            if (state.connectedStudent!.isAsso == true) {
              if (state.connectedStudent!.assoId == null) {
                context
                    .read<AuthenticationCubit>()
                    .errorFound(NO_ASSOCIATION_FOUND_FOR_USER);
              } else {
                context.read<DescriptionAssoCubit>().getAssoInfo(state.connectedStudent!.assoId!,state.connectedStudent!.id);
                Future.microtask(
                    () => Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (context) => assoDescriptionAssoPage(
                              title: "Actualité",
                              connectedStudent: state.connectedStudent!,
                              assoId: state.connectedStudent!.assoId!,
                            )),
                    (Route<dynamic> route) => false,
                  ),
                );
              }
            } else {
              Future.microtask(
                () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                      builder: (context) => FilActualite(
                          title: "Actualité",
                          connectedStudent: state.connectedStudent!)),
                  (Route<dynamic> route) => false,
                ),
              );
            }
          } else {
            context.read<AuthenticationCubit>().errorFound("");
          }
          // Affichage d'un message d'attente en attendant la redirection vers le fil d'actualité
          return const Text("Vous allez être rediriger !");
        } else if (state.status.isLoading) {
          return loading("Pick-Asso");
        } else {
          return const Text(
              "Une erreur est survenu. Essayez de redémarrer l'application");
        }
      },
    );
  }

  Icon getErrorIcon(String errorMsg) {
    IconData iconDatas;

    switch (errorMsg) {
      case (NO_INTERNET_CO_ACCESS_MSG):
        {
          iconDatas = Icons.signal_wifi_bad;
        }
        break;
      case (NO_USER_MATCH_CREDENTIALS_MSG):
        {
          iconDatas = Icons.no_accounts;
        }
        break;
      case (NEED_EMAIL_CONFIRMATION_MSG):
        {
          iconDatas = Icons.mark_email_unread;
        }
        break;
      default:
        {
          iconDatas = Icons.error;
        }
    }

    return Icon(
      iconDatas,
      color: Colors.red,
      size: 24.0,
    );
  }

  showLoadingAnimation(BuildContext context) {
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        });
  }

  removeLoadingAnimation(BuildContext context) {
    Navigator.of(context).pop();
  }

  void connectUser(
      String emailAddress, String password, BuildContext context) async {
    // Vérification de l'accès à internet avant de tenter une connexion utilisateur
    InternetConnectionChecker internetCoChecker = InternetConnectionChecker();
    bool hasAccessToInternetConnection =
        await internetCoChecker.hasAccessToInternetConnection();
    if (!hasAccessToInternetConnection) {
      context.read<AuthenticationCubit>().errorFound(NO_INTERNET_CO_ACCESS_MSG);
      return;
    }

    try {
      showLoadingAnimation(context);

      // Recherche d'un utilisateur correspondant aux identifiants
      final resultAuth = await supabase.auth
          .signInWithPassword(email: emailAddress, password: password);

      if (resultAuth.user == null || resultAuth.user?.id == null) {
        context
            .read<AuthenticationCubit>()
            .errorFound(NO_USER_MATCH_CREDENTIALS_MSG);
        removeLoadingAnimation(context);
      } else {
        removeLoadingAnimation(context);
      }

      // Si un utilisateur est trouvé, on récupère les informations de son profil
      final resultStudent = await supabase
          .from("student")
          .select()
          .eq("userId", resultAuth.user?.id)
          .single();

      Student studentFound = Student.fromJson(resultStudent);

      context.read<AuthenticationCubit>().connexionSucceed(studentFound);
    } on AuthException catch (ex) {
      switch (ex.message) {
        case "Invalid login credentials":
          {
            context
                .read<AuthenticationCubit>()
                .errorFound(NO_USER_MATCH_CREDENTIALS_MSG);
            removeLoadingAnimation(context);
          }
          break;
        case "Email not confirmed":
          {
            context
                .read<AuthenticationCubit>()
                .errorFound(NEED_EMAIL_CONFIRMATION_MSG);
            removeLoadingAnimation(context);
          }
          break;
        default:
          {
            context.read<AuthenticationCubit>().errorFound("${ex.message}");
            removeLoadingAnimation(context);
          }
          break;
      }
    } on Exception catch (ex) {
      context.read<AuthenticationCubit>().errorFound("${ex.toString()}");
      removeLoadingAnimation(context);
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
  Student? connectedStudent;
  final SupabaseClient supabase = Supabase.instance.client;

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
          child: AuthentificationForm(),
        ),
      ),
    );
  }
}
