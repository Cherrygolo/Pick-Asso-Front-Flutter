import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pickasso/Navigation/menuNavigation.dart';
import 'package:pickasso/Utils/colors.dart';

class FilActualite extends StatefulWidget {
  const FilActualite({super.key, required this.title});

  final String title;

  @override
  State<FilActualite> createState() => _FilActualiteState();
}

class _FilActualiteState extends State<FilActualite> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: listViewMenu(context),
      ),
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.title),
        backgroundColor: PICKASSO_PURPLE_MATERIAL_COLOR,
      ),
      body: const Text("Bonjour"),
    );
  }
}
