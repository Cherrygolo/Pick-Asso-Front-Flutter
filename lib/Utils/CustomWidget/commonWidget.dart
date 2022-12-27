import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Bloc/AdressSuggestion/adresse_suggestion_cubit.dart';
import 'package:pickasso/Bloc/DescriptionAsso/description_asso_cubit.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:pickasso/Bloc/Authentification/authentication_cubit.dart';
import 'package:pickasso/Bloc/CreateEvent/create_event_cubit.dart';
import 'package:pickasso/Bloc/ListeAbonnement/list_abonnement_cubit.dart';
import 'package:pickasso/Bloc/ListeEvenement/list_evenement_cubit.dart';
import 'package:pickasso/Bloc/RechercheAssociation/recherche_association_cubit.dart';
import 'package:pickasso/Utils/colors.dart';
import 'package:pickasso/Bloc/FilActualite/fil_actualite_cubit.dart';

/// Externalisation du customMaterialApp de l'application
class CustomMaterialApp extends StatelessWidget {
  CustomMaterialApp(this.homepage, {super.key});

  StatefulWidget homepage;

  @override
  Widget build(BuildContext context) {
    // Liste des BlocProvider pour éviter de les rappeler partout dans le code
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => DescriptionAssoCubit(),
        ),
        BlocProvider(
          create: (context) => AdresseSuggestionCubit(),
        ),
        BlocProvider(
          create: (context) => FilActualiteCubit(),
        ),
        BlocProvider(
          create: (context) => AuthenticationCubit(),
        ),
        BlocProvider(
          create: (context) => CreateEventCubit(),
        ),
        BlocProvider(
          create: (context) => RechercheAssociationCubit(),
        ),
        BlocProvider(
          create: (context) => ListAbonnementCubit(),
        ),
        BlocProvider(
          create: (context) => ListEvenementCubit(),
        ),
      ],
      // Design général de l'application
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        localizationsDelegates: const [GlobalMaterialLocalizations.delegate],
        supportedLocales: const [
          Locale('en'),
        ],
        title: 'Pick-Asso',
        theme: ThemeData(primarySwatch: PICKASSO_PURPLE_MATERIAL_COLOR),
        home: homepage,
      ),
    );
  }
}

/// Méthode qui permet d'afficher une animation de chargement
Widget loading(String title) {
  return Scaffold(
    appBar: AppBar(
      centerTitle: true,
      title: Text(title),
      backgroundColor: PICKASSO_PURPLE_MATERIAL_COLOR,
    ),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: const [
          CircularProgressIndicator(),
          Text("Chargement"),
        ],
      ),
    ),
  );
}

/// Méthode qui permet de récupérer le design des textfield pour une
/// linéarité des design dans l'application
InputDecoration decorationTextField([String? text]) {
  return InputDecoration(
    hintText: text,
    focusedBorder: OutlineInputBorder(
      borderSide:
          const BorderSide(width: 3, color: Color.fromRGBO(250, 155, 70, 100)),
      borderRadius: BorderRadius.circular(10),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide:
          const BorderSide(width: 3, color: Color.fromRGBO(250, 155, 70, 100)),
      borderRadius: BorderRadius.circular(10),
    ),
    filled: true,
    fillColor: const Color.fromRGBO(218, 218, 218, 100),
    contentPadding: const EdgeInsets.all(10.0),
  );
}

class ClickableImage extends StatelessWidget {
  double height;
  double width;
  String imgLink;

  ClickableImage(
      @required this.height, @required this.width, @required this.imgLink);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: this.height,
      width: this.width,
      child: InkWell(
        onTap: () => showDialog(
            builder: (BuildContext context) => AlertDialog(
                  backgroundColor: Colors.transparent,
                  insetPadding: const EdgeInsets.all(2),
                  title: Container(
                    decoration: const BoxDecoration(),
                    width: MediaQuery.of(context).size.width,
                    child: Flex(
                      direction: Axis.horizontal,
                      children: [
                        Expanded(
                          child: Image.network(imgLink),
                        ),
                      ],
                    ),
                  ),
                ),
            context: context),
        child: Image.network(imgLink),
      ),
    );
  }
}

/// Methode de génération de textfield personnalisée 
Widget textField(String hintText, double heigth, double width,
    TextEditingController controller, bool isDate, int nbLine) {
  return Row(
    children: [
      const Padding(padding: EdgeInsets.all(10.0)),
      Flexible(
        child: SizedBox(
          width: width,
          height: heigth,
          child: TextField(
            maxLines: nbLine,
            decoration: decorationTextField(),
            controller: controller,
          ),
        ),
      ),
    ],
  );
}
