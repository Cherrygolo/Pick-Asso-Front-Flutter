import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Entity/student.dart';
import 'package:pickasso/Navigation/menuNavigation.dart';
import 'package:pickasso/Bloc/description_asso_cubit.dart';
import 'package:pickasso/Entity/association.dart';
import 'package:pickasso/Entity/associationInfo.dart';
import 'package:pickasso/Utils/CustomWidget/PageWidget/etuDescriptionAssoWidget.dart';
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

class AssoEtuDescriptionAssoPage extends StatefulWidget {
  const AssoEtuDescriptionAssoPage({super.key, required this.title, required this.assoId, required this.connectedStudent});

  final String title;
  final int assoId;
  final Student connectedStudent;

  @override
  State<AssoEtuDescriptionAssoPage> createState() => _AssoDescriptionAssoState();
}

class _AssoDescriptionAssoState extends State<AssoEtuDescriptionAssoPage> {

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DescriptionAssoCubit, DescriptionAssoState>(
      builder: (context, state) {
        if (state is DescriptionAssoLoading) {
          return loading("Chargement ");
        } else if (state is DescriptionAssoLoaded) {
          List<Widget> infoWidgets = [];
          infoWidgets.addAll(getAssoInfoWidget(state.asso));
          infoWidgets.addAll(convertAssoInfoInWidget(state.assoInfos));

          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: Text(widget.title),
              //backgroundColor: Color.fromARGB(255, 146, 99, 135),
            ),
            drawer: Drawer(
              child: listViewMenu(context, widget.connectedStudent),
            ),
            body: Column(
              children: [
                AssoEtuHeader(state.asso,context,widget.connectedStudent),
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
          return const Text("Error");
        }
      },
    );
  }
}
