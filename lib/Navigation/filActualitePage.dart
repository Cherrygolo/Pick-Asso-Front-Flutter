import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Navigation/menuNavigation.dart';
import 'package:pickasso/Utils/colors.dart';
import 'package:pickasso/Bloc/fil_actualite_cubit.dart';
import 'package:pickasso/Utils/CustomWidget/PageWidget/filActualiteWidget.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';
import 'package:pickasso/Bloc/authentication_cubit.dart';
import 'package:pickasso/Entity/student.dart';

class FilActualite extends StatefulWidget {
  const FilActualite(
      {super.key, required this.title, required this.connectedStudent});

  final String title;
  final Student connectedStudent;

  @override
  State<FilActualite> createState() => _FilActualiteState();
}

class _FilActualiteState extends State<FilActualite> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FilActualiteCubit, FilActualiteState>(
      builder: (context, state) {
        print(context.read<AuthenticationCubit>().state.status);
        if (state is FilActualiteInitial) {
          context.read<FilActualiteCubit>().getEvents();
          return loading(widget.title);
        } else if (state is FilActualiteLoading) {
          return loading(widget.title);
        } else if (state is FilActualiteLoaded) {
          return Scaffold(
            drawer: Drawer(
              child: listViewMenu(context, widget.connectedStudent),
            ),
            appBar: AppBar(
              centerTitle: true,
              title: Text(widget.title),
              backgroundColor: PICKASSO_PURPLE_MATERIAL_COLOR,
            ),
            body: SafeArea(
              child: RefreshIndicator(
                onRefresh: context.read<FilActualiteCubit>().getEvents,
                child: ListView.builder(
                    itemCount: state.listEvent.length,
                    itemBuilder: (context, i) {
                      return Container(
                        child: Card(
                          elevation: 10,
                          margin: const EdgeInsets.all(5.0),
                          color: PICKASSS_BEIGE_COLOR,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: columnFilActualite(state, i, context),
                        ),
                      );
                    }),
              ),
            ),
          );
        } else {
          return const Text("Erreur lors du démarrage de l'application");
        }
      },
    );
  }
}
