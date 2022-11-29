import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Bloc/authentication_cubit.dart';
import 'package:pickasso/Utils/colors.dart';

import '../../Bloc/fil_actualite_cubit.dart';

class CustomMaterialApp extends StatelessWidget {
  CustomMaterialApp(@required this.homepage);

  StatefulWidget homepage;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => FilActualiteCubit(),
        ),
        BlocProvider(
          create: (context) => AuthenticationCubit(),
        ),
      ],
      child: MaterialApp(
        title: 'Pick-Asso',
        theme: ThemeData(primarySwatch: PICKASSO_PURPLE_MATERIAL_COLOR),
        home: homepage,
      ),
    );
  }
}
