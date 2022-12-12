import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Bloc/description_asso_cubit.dart';
import 'package:pickasso/Bloc/list_abonnement_cubit.dart';
import 'package:pickasso/Entity/student.dart';
import 'package:pickasso/Navigation/etuDescriptionAssoPage.dart';
import 'package:pickasso/Navigation/menuNavigation.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';
import 'package:pickasso/Utils/colors.dart';

class ListAbonnemment extends StatefulWidget {
  const ListAbonnemment(
      {super.key, required this.title, required this.connectedStudent});

  final String title;
  final Student connectedStudent;

  @override
  State<ListAbonnemment> createState() => _ListAbonnemmentState();
}

class _ListAbonnemmentState extends State<ListAbonnemment> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ListAbonnementCubit, ListAbonnementState>(
      builder: (context, state) {
        if (state is ListAbonnementInitial) {
          context
              .read<ListAbonnementCubit>()
              .getAsso(widget.connectedStudent.id);
          return loading(widget.title);
        } else if (state is ListAbonnementLoading) {
          return loading(widget.title);
        } else if (state is ListAbonnementLoaded) {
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
                onRefresh: context.read<ListAbonnementCubit>().refresh,
                child: ListView.builder(
                    itemCount: state.listAssociation.length,
                    itemBuilder: (context, i) {
                      return Container(
                        child: GestureDetector(
                          onTap: () {
                            context.read<DescriptionAssoCubit>().getAssoInfo(
                                state.listAssociation[i].id,
                                widget.connectedStudent.id);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      AssoEtuDescriptionAssoPage(
                                          title: "Information association",
                                          assoId: state.listAssociation[i].id,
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
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      if (state.listAssociation[i].avatarId
                                          .isNotEmpty)
                                        SizedBox(
                                            width: 100,
                                            height: 100,
                                            child: Image.network(state
                                                .listAssociation[i].avatarId)),
                                      Flexible(
                                        child: RichText(
                                          overflow: TextOverflow.clip,
                                          text: TextSpan(
                                              style: const TextStyle(
                                                color: Colors.black,
                                                decoration:
                                                    TextDecoration.underline,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              text:
                                                  state.listAssociation[i].name,
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {}),
                                        ),
                                      ),
                                      const Padding(
                                          padding: EdgeInsets.all(5.0)),
                                      if (state.listAssociation[i].isFollow !=
                                              null &&
                                          state.listAssociation[i].isFollow!)
                                        ElevatedButton(
                                          style: DANGER_BUTTON_STYLE,
                                          onPressed: () {
                                            context
                                                .read<ListAbonnementCubit>()
                                                .unfollow(
                                                    state.listAssociation[i].id,
                                                    widget.connectedStudent.id);
                                          },
                                          child: const Text('Se désabonner'),
                                        ),
                                      if (state.listAssociation[i].isFollow ==
                                              null ||
                                          !state.listAssociation[i].isFollow!)
                                        ElevatedButton(
                                          style: BASE_BUTTON_STYLE,
                                          onPressed: () {
                                            context
                                                .read<ListAbonnementCubit>()
                                                .follow(
                                                    state.listAssociation[i].id,
                                                    widget.connectedStudent.id);
                                          },
                                          child: const Text('S\'abonner'),
                                        ),
                                    ],
                                  ),
                                ],
                              )),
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
