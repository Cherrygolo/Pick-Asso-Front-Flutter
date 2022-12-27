import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Entity/Student/student.dart';
import 'package:pickasso/Entity/Theme/theme.dart';
import 'package:pickasso/Navigation/menuNavigation.dart';
import 'package:pickasso/Navigation/DescriptionAsso/editionAsso.dart';
import 'package:pickasso/Bloc/DescriptionAsso/description_asso_cubit.dart';
import 'package:pickasso/Entity/Association/association.dart';
import 'package:pickasso/Entity/AssociationInfo/associationInfo.dart';
import 'package:pickasso/Utils/CustomWidget/PageWidget/asso_DescriptionAssoWidget.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';

List<Widget> getAssoInfoWidget(Association asso) {
  List<StatelessWidget> widgets = [];
  widgets.add(DisplayInfoBlock("Description", asso.description.toString()));
  widgets.add(DisplayInfoBlock("Adresse", asso.address.toString()));
  return widgets;
}

List<Widget> convertAssoInfoInWidget(List<AssociationInfo> assoInfos) {
  List<StatelessWidget> widgets = [];
  for (AssociationInfo assoInfo in assoInfos) {
    widgets.add(DisplayInfoBlock(
        assoInfo.infoName.toString(), assoInfo.infoValue.toString()));
  }
  return widgets;
}

List<Widget> convertThemeInAssoInfoWidget(List<Themes> themes) {
  String stringifyTheme = "";
  List<StatelessWidget> widgets = [];
  for (Themes t in themes) {
    stringifyTheme = stringifyTheme + t.theme+ ', ';
  }
  if (stringifyTheme != "") {
    stringifyTheme = stringifyTheme.substring(0, stringifyTheme.length-2);
  }
  if (themes.isNotEmpty) {
    widgets.add(DisplayInfoBlock("Theme", stringifyTheme));
  }

  return widgets;
}

class assoDescriptionAssoPage extends StatefulWidget {
  const assoDescriptionAssoPage({super.key, required this.title, required this.assoId, required this.connectedStudent});

  final String title;
  final int assoId;
  final Student connectedStudent;

  @override
  State<assoDescriptionAssoPage> createState() => _assoDescriptionAssoState();
}

class _assoDescriptionAssoState extends State<assoDescriptionAssoPage> {

  /// Renvoie vers la page d'édition d'asso
  void goToEdition() {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => AssoEditionPage(title: "Pick-Asso",connectedStudent: widget.connectedStudent, assoId: widget.assoId)),
    );
  }

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<DescriptionAssoCubit, DescriptionAssoState>(
      builder: (context, state) {
        if (state is DescriptionAssoInitial) {
          context.read<DescriptionAssoCubit>().getAssoInfo(widget.assoId,widget.connectedStudent.id);
          return loading("Chargement");
        } else if (state is DescriptionAssoLoading) {
          return loading("Chargement ");
        } else if (state is DescriptionAssoLoaded) {
          Association monAsso = state.asso;
          print(state.asso.avatarId);
          List<AssociationInfo> myAssoInfos = state.assoInfos;
          List<Widget> infoWidgets = [];
          infoWidgets.addAll(getAssoInfoWidget(monAsso));
          infoWidgets.addAll(convertAssoInfoInWidget(myAssoInfos));
          infoWidgets.addAll(convertThemeInAssoInfoWidget(state.currentTheme));

          return Scaffold(
            drawer: Drawer(
              child: listViewMenu(context, widget.connectedStudent),
            ),
            appBar: AppBar(
              centerTitle: true,
              title: Text(widget.title),
              //backgroundColor: Color.fromARGB(255, 146, 99, 135),
            ),
            body: Column(
              children: [
                AssoHeader(monAsso.name.toString(), () {
                  goToEdition();
                },
                    monAsso.avatarId.toString()),
                Flexible(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                      child: Column(
                        children: infoWidgets,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          return Text("Error");
        }
      },
    );
  }
}
