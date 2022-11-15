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