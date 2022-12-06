import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:pickasso/Bloc/description_asso_cubit.dart';
import 'package:pickasso/Navigation/etuDescriptionAssoPage.dart';
import 'package:pickasso/Utils/CustomWidget/PageWidget/rechercheAssociationPageWidget.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:pickasso/Bloc/recherche_association_cubit.dart';
import 'package:pickasso/Entity/theme.dart';
import 'package:pickasso/Navigation/menuNavigation.dart';
import 'package:pickasso/Utils/colors.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';
import 'package:pickasso/Entity/student.dart';

class RechercheAssociation extends StatefulWidget {
  const RechercheAssociation(
      {super.key, required this.title, required this.connectedStudent});

  final String title;
  final Student connectedStudent;

  @override
  State<RechercheAssociation> createState() => _RechercheAssociationState();
}

class _RechercheAssociationState extends State<RechercheAssociation> {
  TextEditingController enterText = TextEditingController();

  TypeRecherche type = TypeRecherche.nom;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RechercheAssociationCubit, RechercheAssociationState>(
      builder: (context, state) {
        if (state is RechercheAssociationInitial) {
          context.read<RechercheAssociationCubit>().getAllAssos();
          return loading(widget.title);
        } else if (state is RechercheAssociationLoading) {
          return loading(widget.title);
        } else if (state is RechercheAssociationLoaded) {
          final items = state.listThemes
              .map((theme) => MultiSelectItem<Themes>(theme, theme.theme))
              .toList();
          List<Themes> selectedTheme = [];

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
                child: Column(
              children: [
                Container(
                  color: const Color.fromARGB(200, 146, 99, 135),
                  child: Column(
                    children: [
                      const Padding(padding: EdgeInsets.all(10.0)),
                      if (type == TypeRecherche.nom) textfieldName(enterText),
                      if (type == TypeRecherche.theme)
                        SizedBox(
                          width: 350,
                          child: MultiSelectDialogField(
                            items: items,
                            title: const Text("Thèmes"),
                            selectedColor: PICKASSO_MATERIAL_COLOR_ORANGE,
                            decoration: BoxDecoration(
                              color: const Color.fromRGBO(218, 218, 218, 100),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(40)),
                              border: Border.all(
                                color: PICKASSO_MATERIAL_COLOR_ORANGE,
                                width: 2,
                              ),
                            ),
                            buttonIcon: const Icon(
                              Icons.add,
                              color: Colors.black,
                            ),
                            buttonText: const Text(
                              "Thèmes",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                              ),
                            ),
                            onConfirm: (results) {
                              selectedTheme = results;
                            },
                          ),
                        ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Par nom :"),
                          Radio<TypeRecherche>(
                            fillColor: MaterialStateColor.resolveWith(
                                (states) => PICKASSO_MATERIAL_COLOR_ORANGE),
                            value: TypeRecherche.nom,
                            groupValue: type,
                            onChanged: (TypeRecherche? value) {
                              setState(() {
                                type = value!;
                              });
                            },
                          ),
                          const Text("Par thème :"),
                          Radio<TypeRecherche>(
                            fillColor: MaterialStateColor.resolveWith(
                                (states) => PICKASSO_MATERIAL_COLOR_ORANGE),
                            value: TypeRecherche.theme,
                            groupValue: type,
                            onChanged: (TypeRecherche? value) {
                              setState(() {
                                type = value!;
                              });
                            },
                          ),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: () {
                          if (type == TypeRecherche.nom) {
                            context
                                .read<RechercheAssociationCubit>()
                                .getAssosByName(state.listAssociation,
                                    state.listThemes, enterText.text);
                          } else if (type == TypeRecherche.theme) {
                            context
                                .read<RechercheAssociationCubit>()
                                .getAssosByTheme(state.listAssociation,
                                    state.listThemes, selectedTheme);
                          }
                        },
                        style: BASE_BUTTON_STYLE,
                        child: SizedBox(
                          width: 100.0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text("Rechercher "),
                              Icon(Icons.search),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                      itemCount: state.listAssociationSelected.length,
                      itemBuilder: (context, i) {
                        return GestureDetector(
                          onTap: () {
                            context.read<DescriptionAssoCubit>().getAssoInfo(
                                state.listAssociationSelected[i].id,
                                widget.connectedStudent.id);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      AssoEtuDescriptionAssoPage(
                                          title: "Information association",
                                          assoId: state
                                              .listAssociationSelected[i].id,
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
                              child: Row(
                                children: [
                                  if (state.listAssociationSelected[i].avatarId
                                      .isNotEmpty)
                                    SizedBox(
                                        width: 100,
                                        height: 100,
                                        child: Image.network(state
                                            .listAssociationSelected[i]
                                            .avatarId)),
                                  Flexible(
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: RichText(
                                        overflow: TextOverflow.clip,
                                        text: TextSpan(
                                          style: const TextStyle(
                                            color: Colors.black,
                                            decoration:
                                                TextDecoration.underline,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          text: state
                                              .listAssociationSelected[i].name,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              )),
                        );
                      }),
                ),
              ],
            )),
          );
        } else {
          return const Text("Erreur lors du démarrage de l'application");
        }
      },
    );
  }
}
