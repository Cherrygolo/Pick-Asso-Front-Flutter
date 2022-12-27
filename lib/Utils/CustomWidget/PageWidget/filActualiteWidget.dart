import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pickasso/Entity/Event/event.dart';
import 'package:pickasso/Utils/colors.dart';

/// Affichage de la ligne d'information de l'association
Widget rowAsso(List<Event> listEvent, int i){
  return Row(
    children: [
      if (listEvent[i].assoAvatarId != null && listEvent[i].assoAvatarId!
          .isNotEmpty)
        SizedBox(
            width: 100,
            height: 100,
            child: Image.network(listEvent[i].assoAvatarId!)),
      const Padding(padding: EdgeInsets.all(20.0)),
      Flexible(
        child: Text(
          listEvent[i].assoName != null ?
          listEvent[i].assoName! : "",
          style: const TextStyle(
            fontSize: 25,
          ),
          overflow: TextOverflow.clip,
          textAlign: TextAlign.center,
        ),
      ),
    ],
  );
}

/// Affichage de la ligne du titre de l'évènements
Widget rowTitle(List<Event> listEvent, int i) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const Padding(padding: EdgeInsets.all(10.0)),
      Flexible(
        child: Text(
          listEvent[i].name,
          style: const TextStyle(
            fontSize: 35,
            color: PICKASSO_RED_COLOR,
          ),
          overflow: TextOverflow.clip,
          textAlign: TextAlign.center,
        ),
      ),
      const Padding(padding: EdgeInsets.all(10.0)),
    ],
  );
}

/// Affichage de la ligne de la date et de l'heure de l'évènement
Widget rowDateTime(List<Event> listEvent, int i) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        listEvent[i].datetime,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 20,
        ),
      ),
    ],
  );
}

/// Affichage de l'image de l'èvènement
Widget rowImage(List<Event> listEvent, int i, BuildContext context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      if (listEvent[i].illustrationid.isNotEmpty)
        SizedBox(
          height: 200,
          width: 350,
          child: InkWell(
            // Permet d'avoir l'image qui s'aggrandie quand on clique dessus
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
                              child: Image.network(
                                listEvent[i].illustrationid,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                context: context),
            child: Image.network(
              listEvent[i].illustrationid,
            ),
          ),
        )
    ],
  );
}

/// Affichage de la ligne de la description de l'évènement
Widget rowDescription(List<Event> listEvent, int i) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const Padding(padding: EdgeInsets.all(2.0)),
      Flexible(
        child: Text(
          listEvent[i].description,
          overflow: TextOverflow.clip,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 20,
          ),
        ),
      ),
      const Padding(padding: EdgeInsets.all(2.0)),
    ],
  );
}

/// Affichage de la ligne de fin avec le nombre de place et le prix de l'évènement
Widget rowFooter(List<Event> listEvent, int i) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      if (listEvent[i].prix > 0.0)
        Text(
          "${listEvent[i].prix} € ",
          style: const TextStyle(
            fontSize: 20,
          ),
        ),
      const Padding(padding: EdgeInsets.all(2.0)),
      if (listEvent[i].nbplace > 0)
        Text(
          "${listEvent[i].nbplace} place au total",
          style: const TextStyle(
            fontSize: 20,
          ),
        ),
    ],
  );
}

/// Combinaison de toute les partie de la card d'un évnènement
Widget columnFilActualite(
    List<Event> listEvent, int i, BuildContext context) {
  return Column(
    children: [
      rowAsso(listEvent, i),
      rowTitle(listEvent, i),
      const Padding(padding: EdgeInsets.all(5.0)),
      rowDateTime(listEvent, i),
      const Padding(padding: EdgeInsets.all(5.0)),
      rowImage(listEvent, i, context),
      const Padding(padding: EdgeInsets.all(5.0)),
      rowDescription(listEvent, i),
      const Padding(padding: EdgeInsets.all(20.0)),
      rowFooter(listEvent, i),
      const Padding(padding: EdgeInsets.all(20.0)),
    ],
  );
}
