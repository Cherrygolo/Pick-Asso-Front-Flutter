import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Bloc/DescriptionAsso/description_asso_cubit.dart';
import 'package:pickasso/Bloc/ListeEvenement/list_evenement_cubit.dart';
import 'package:pickasso/Navigation/DescriptionAsso/etuDescriptionAssoPage.dart';
import 'package:pickasso/Navigation/menuNavigation.dart';
import 'package:pickasso/Utils/colors.dart';
import 'package:pickasso/Bloc/FilActualite/fil_actualite_cubit.dart';
import 'package:pickasso/Utils/CustomWidget/PageWidget/filActualiteWidget.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';
import 'package:pickasso/Entity/Student/student.dart';

class ListeEvenement extends StatefulWidget {
  const ListeEvenement(
      {super.key, required this.title, required this.connectedStudent, required this.assoId});

  final String title;
  final Student connectedStudent;
  final int assoId;

  @override
  State<ListeEvenement> createState() => _ListeEvenementState();
}

class _ListeEvenementState extends State<ListeEvenement> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ListEvenementCubit, ListEvenementState>(
      builder: (context, state) {
        if (state is ListEvenementInitial) {
          context
              .read<ListEvenementCubit>()
              .getEvents(widget.assoId);
          return loading(widget.title);
        } else if (state is ListEvenementLoading) {
          return loading(widget.title);
        } else if (state is ListEvenementLoaded) {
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
                onRefresh: context.read<FilActualiteCubit>().refresh,
                child: ListView.builder(
                    itemCount: state.listEvent.length,
                    itemBuilder: (context, i) {
                      return Container(
                        child: GestureDetector(
                          onTap: () {
                            context.read<DescriptionAssoCubit>().getAssoInfo(
                                state.listEvent[i].assoId,
                                widget.connectedStudent.id);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      AssoEtuDescriptionAssoPage(
                                          title: "Information association",
                                          assoId: state.listEvent[i].assoId,
                                          connectedStudent:
                                          widget.connectedStudent)),
                            );
                          },
                          child: Card(
                            elevation: 10,
                            margin: const EdgeInsets.all(5.0),
                            color: PICKASSS_BEIGE_COLOR,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: columnFilActualite(state.listEvent, i, context),
                          ),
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
