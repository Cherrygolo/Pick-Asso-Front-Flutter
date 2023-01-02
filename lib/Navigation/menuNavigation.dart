import 'package:flutter/material.dart';
import 'package:pickasso/Bloc/CreateEvent/create_event_cubit.dart';
import 'package:pickasso/Bloc/FilActualite/fil_actualite_cubit.dart';
import 'package:pickasso/Bloc/ListeAbonnement/list_abonnement_cubit.dart';
import 'package:pickasso/Bloc/ListeEvenement/list_evenement_cubit.dart';
import 'package:pickasso/Navigation/DescriptionAsso/listeEventAssoPage.dart';
import 'package:pickasso/Navigation/ListeAbonnement/listAbonnemmentPage.dart';
import 'package:pickasso/Navigation/FilActualite/filActualitePage.dart';
import 'package:pickasso/Navigation/RechercheAssociation/rechercheAssociationPage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Bloc/Authentification/authentication_cubit.dart';
import 'package:pickasso/main.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pickasso/Entity/Student/student.dart';
import 'package:pickasso/Utils/Utils.dart';
import 'package:pickasso/Navigation/Profil/profilPage.dart';
import 'package:pickasso/Navigation/CreateEvent/creationEventPage.dart';
import 'package:pickasso/Navigation/DescriptionAsso/asso_DescriptionAsso.dart';

/// Construit le header dédié à l'affichage des informations
/// de l'étudiant connecté, dans menu de navigation
Widget constructConnectedUserAccountsDrawerHeader(
    BuildContext context, Student connectedStudent) {

  return UserAccountsDrawerHeader(
    accountName: Text(connectedStudent.username),
    accountEmail: Text(connectedStudent.mail),
    currentAccountPicture: CircleAvatar(
      backgroundImage: getStudentAvatar(connectedStudent),
    ),
  );
}


///Retourne le contenu du menu de navigation adapté pour une association étudiante
Widget listViewMenuForAsso(BuildContext context, Student connectedStudent) {
  return SliverToBoxAdapter(
    child:
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          constructConnectedUserAccountsDrawerHeader(
              context, connectedStudent),
          ListTile(
            title: const Text(
              "PROFIL",
            ),
            leading: const Icon(Icons.person),
            onTap: () {
              Navigator.push(
                  context,
                MaterialPageRoute(
                    builder: (context) => assoDescriptionAssoPage(
                      title: "Actualité",
                      connectedStudent: connectedStudent!,
                      assoId: connectedStudent.assoId!,
                    ),
                ),
              );
            },
          ),
          ListTile(
            title: const Text(
              "MES EVENEMENTS",
            ),
            leading: const Icon(Icons.newspaper),
            onTap: () {
              context.read<ListEvenementCubit>().getEvents(connectedStudent.assoId!);
              Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>
                      ListeEvenement(
                          title: "Mes évènements",
                          connectedStudent: connectedStudent,
                          assoId: connectedStudent.assoId!
                      )
                  )
              );
            },
          ),
          ListTile(
            title: const Text(
              "CREATION D'EVENEMENT",
            ),
            leading: const Icon(Icons.add),
            onTap: () {
              context.read<CreateEventCubit>().refresh("", "");
              Navigator.push(
                  context,
                MaterialPageRoute(
                  builder: (context) => CreationEvent(
                    title: "Création d'évènement",
                    connectedStudent: connectedStudent!,
                  ),
                ),
              );
            },
          ),
        ],
      ),
  );
}


///Retourne le contenu du menu de navigation adapté pour un étudiant
Widget listViewMenuForStudent(BuildContext context, Student connectedStudent) {
  return SliverToBoxAdapter(
      child:
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
          constructConnectedUserAccountsDrawerHeader(
          context, connectedStudent),
            ListTile(
              title: const Text(
                "ACTUALITE",
              ),
              leading: const Icon(Icons.newspaper),
              onTap: () {
                context
                    .read<FilActualiteCubit>()
                    .getEvents(connectedStudent.id);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => FilActualite(
                          title: "Actualité",
                          connectedStudent: connectedStudent)),
                );
              },
            ),
            ListTile(
              title: const Text(
                "PROFIL",
              ),
              leading: const Icon(Icons.person),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => Profil(
                          title: "Profil",
                          connectedStudent: connectedStudent)),
                );
              },
            ),
            ListTile(
              title: const Text(
                "RECHERCHE",
              ),
              leading: const Icon(Icons.search),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => RechercheAssociation(
                          title: "Recherche d'association",
                          connectedStudent: connectedStudent)),
                );
              },
            ),
            ListTile(
                title: const Text(
                  "ABONNEMENTS",
                ),
                leading: const Icon(Icons.favorite),
                onTap: () {
                  context
                      .read<ListAbonnementCubit>()
                      .getAsso(connectedStudent.id);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ListAbonnemment(
                            title: "Liste d'abonnement",
                            connectedStudent: connectedStudent)),
                  );
                },
              ),
          ],
        ),
  );
}


/// Widget correspondant au menu de navigation
Widget listViewMenu(BuildContext context, Student connectedStudent) {
  return CustomScrollView(
    physics: const NeverScrollableScrollPhysics(),
    slivers: [
      if(connectedStudent.isAsso == true) listViewMenuForAsso(context, connectedStudent),
      if(connectedStudent.isAsso == false) listViewMenuForStudent(context, connectedStudent),
      SliverFillRemaining(
        hasScrollBody: false,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: ListTile(
            title: const Text(
              "DECONNEXION",
            ),
            leading: const Icon(Icons.power_settings_new),
            onTap: () {
              final SupabaseClient supabase = Supabase.instance.client;
              context.read<AuthenticationCubit>().deconnexion();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                    builder: (context) => const MyHomePage(title: "Pick-asso")),
                (Route<dynamic> route) => false,
              );
            },
          ),
        ),
      ),
    ],
  );
}
