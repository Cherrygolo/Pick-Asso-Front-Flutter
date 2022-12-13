import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pickasso/Bloc/fil_actualite_cubit.dart';
import 'package:pickasso/Utils/colors.dart';

Widget rowTitle(FilActualiteLoaded state, int i) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const Padding(padding: EdgeInsets.all(10.0)),
      Flexible(
        child: Text(
          state.listEvent[i].name,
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

Widget rowDateTime(FilActualiteLoaded state, int i) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        state.listEvent[i].datetime,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 20,
        ),
      ),
    ],
  );
}

Widget rowImage(FilActualiteLoaded state, int i, BuildContext context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      if (state.listEvent[i].illustrationid.isNotEmpty)
        SizedBox(
          height: 200,
          width: 350,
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
                              child: Image.network(
                                state.listEvent[i].illustrationid,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                context: context),
            child: Image.network(
              state.listEvent[i].illustrationid,
            ),
          ),
        )
    ],
  );
}

Widget rowDescription(FilActualiteLoaded state, int i) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const Padding(padding: EdgeInsets.all(2.0)),
      Flexible(
        child: Text(
          state.listEvent[i].description,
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

Widget rowFooter(FilActualiteLoaded state, int i) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      if (state.listEvent[i].prix > 0.0)
        Text(
          "${state.listEvent[i].prix} € ",
          style: const TextStyle(
            fontSize: 20,
          ),
        ),
      const Padding(padding: EdgeInsets.all(2.0)),
      if (state.listEvent[i].nbplace > 0)
        Text(
          "${state.listEvent[i].nbplace} place au total",
          style: const TextStyle(
            fontSize: 20,
          ),
        ),
    ],
  );
}

Widget columnFilActualite(
    FilActualiteLoaded state, int i, BuildContext context) {
  return Column(
    children: [
      const Padding(padding: EdgeInsets.all(20.0)),
      rowTitle(state, i),
      const Padding(padding: EdgeInsets.all(5.0)),
      rowDateTime(state, i),
      const Padding(padding: EdgeInsets.all(5.0)),
      rowImage(state, i, context),
      const Padding(padding: EdgeInsets.all(5.0)),
      rowDescription(state, i),
      const Padding(padding: EdgeInsets.all(20.0)),
      rowFooter(state, i),
      const Padding(padding: EdgeInsets.all(20.0)),
    ],
  );
}
