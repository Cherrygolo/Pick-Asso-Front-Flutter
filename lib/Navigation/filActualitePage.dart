import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Navigation/menuNavigation.dart';
import 'package:pickasso/Utils/colors.dart';
import 'package:pickasso/Bloc/fil_actualite_cubit.dart';
import 'package:pickasso/Utils/CustomWidget/PageWidget/filActualiteWidget.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';

class FilActualite extends StatefulWidget {
  const FilActualite({super.key, required this.title});

  final String title;

  @override
  State<FilActualite> createState() => _FilActualiteState();
}

class _FilActualiteState extends State<FilActualite> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FilActualiteCubit(),
      child: BlocBuilder<FilActualiteCubit, FilActualiteState>(
        builder: (context, state) {
          if (state is FilActualiteInitial) {
            context.read<FilActualiteCubit>().getEvents();
            return loading(widget.title);
          } else if (state is FilActualiteLoading) {
            return loading(widget.title);
          } else if (state is FilActualiteLoaded) {
            return Scaffold(
              drawer: Drawer(
                child: listViewMenu(context),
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
      ),
    );
  }
}
