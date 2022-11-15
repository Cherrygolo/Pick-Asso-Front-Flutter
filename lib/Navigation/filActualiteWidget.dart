import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pickasso/Bloc/fil_actualite_cubit.dart';
import 'package:pickasso/Navigation/menuNavigation.dart';
import 'package:pickasso/Utils/colors.dart';

String buildDatetime(DateTime dateTime) {
  String minute = "${dateTime.minute}";
  if (minute.length == 1) {
    minute = "0$minute";
  }
  return "${dateTime.day}/${dateTime.month}/${dateTime.year}   ${dateTime.hour}:${minute}";
}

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
        buildDatetime(state.listEvent[i].datetime),
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 20,
        ),
      ),
    ],
  );
}

Widget rowImage(FilActualiteLoaded state, int i) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      state.listEvent[i].illustrationid.isNotEmpty
          ? Image.network(
              state.listEvent[i].illustrationid,
              height: 200,
              width: 350,
              fit: BoxFit.fitWidth,
            )
          : const Text(""),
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

Widget columnFilActualite(FilActualiteLoaded state, int i) {
    return Column(
      children: [
        const Padding(padding: EdgeInsets.all(20.0)),
        rowTitle(state, i),
        rowDateTime(state, i),
        rowImage(state, i),
        rowDescription(state, i),
        const Padding(padding: EdgeInsets.all(20.0)),
        rowFooter(state, i),
        const Padding(padding: EdgeInsets.all(20.0)),
      ],
    );
}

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
