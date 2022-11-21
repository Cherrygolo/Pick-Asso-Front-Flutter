import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:pickasso/Utils/colors.dart';

class CustomMaterialApp extends StatelessWidget {

  CustomMaterialApp (@required this.homepage);

  StatefulWidget homepage;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pick-Asso',
      theme: ThemeData(primarySwatch: PICKASSO_PURPLE_MATERIAL_COLOR),
      home: homepage,
    );
  }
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