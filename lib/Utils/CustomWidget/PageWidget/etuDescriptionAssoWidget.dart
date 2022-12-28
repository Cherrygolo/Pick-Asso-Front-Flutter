import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Bloc/DescriptionAsso/description_asso_cubit.dart';
import 'package:pickasso/Bloc/ListeEvenement/list_evenement_cubit.dart';
import 'package:pickasso/Entity/Association/association.dart';
import 'package:pickasso/Entity/Student/student.dart';
import 'package:pickasso/Navigation/DescriptionAsso/listeEventAssoPage.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';
import 'package:pickasso/Utils/colors.dart';

/// Toute la partie haute de la page d'information d'association vue étudiante
Widget AssoEtuHeader(
    Association myAsso, BuildContext context, Student currentStudent) {
  return Center(
    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(0),
        boxShadow: const [
          BoxShadow(
              color: Colors.grey,
              blurRadius: 5,
              spreadRadius: 1,
              offset: Offset(4, 4)),
        ],
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0, 15, 0, 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                children: [
                  // Nom de l'association
                  Text(myAsso.name,
                      textScaleFactor: 3.5,
                      overflow: TextOverflow.clip,
                      textAlign: TextAlign.left,
                      style: const TextStyle(
                        color: PICKASSO_RED_COLOR,
                        decoration: TextDecoration.underline,
                      )),
                  // Partie du bouton d'abonnement et de désabonnement
                  Row(
                    children: [
                      if (myAsso.isFollow != null && myAsso.isFollow!)
                        ElevatedButton(
                          style: DANGER_BUTTON_STYLE,
                          onPressed: () {
                            context
                                .read<DescriptionAssoCubit>()
                                .unfollow(myAsso.id, currentStudent.id);
                          },
                          child: const Text('Se désabonner'),
                        ),
                      if (myAsso.isFollow == null || !myAsso.isFollow!)
                        ElevatedButton(
                          style: BASE_BUTTON_STYLE,
                          onPressed: () {
                            context
                                .read<DescriptionAssoCubit>()
                                .follow(myAsso.id, currentStudent.id);
                          },
                          child: const Text('S\'abonner'),
                        ),
                      const Padding(padding: EdgeInsets.all(2.0)),
                      // Bouton qui permet d'afficher la liste des évènements de l'association
                      ElevatedButton(
                        style: BASE_BUTTON_STYLE,
                        onPressed: () {
                          context
                              .read<ListEvenementCubit>()
                              .getEvents(myAsso.id);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => ListeEvenement(
                                      title: "Liste évènement",
                                      assoId: myAsso.id,
                                      connectedStudent: currentStudent,
                                    )),
                          );
                        },
                        child: const Text('Liste évènement'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Padding(padding: EdgeInsets.fromLTRB(20, 0, 0, 0)),
            ClickableImage(100, 100, myAsso.avatarId),
          ],
        ),
      ),
    ),
  );
}
