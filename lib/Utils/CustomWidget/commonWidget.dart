import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Bloc/description_asso_cubit.dart';
import 'package:pickasso/Utils/colors.dart';

class CustomMaterialApp extends StatelessWidget {

  CustomMaterialApp(@required this.homepage);

  StatefulWidget homepage;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DescriptionAssoCubit(),
      child: MaterialApp(
        title: 'Pick-Asso',
        theme: ThemeData(primarySwatch: PICKASSO_PURPLE_MATERIAL_COLOR),
        home: homepage,
      ),
    );
  }
}