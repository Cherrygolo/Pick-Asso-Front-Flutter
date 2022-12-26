import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:pickasso/Navigation/Profil/editProfilPage.dart';

import '../../Entity/Student/student.dart';
import '../../Utils/CustomWidget/PageWidget/profilWidget.dart';
import '../../Utils/CustomWidget/commonWidget.dart';
import '../../Utils/Utils.dart';
import '../../Utils/colors.dart';
import '../menuNavigation.dart';

class Profil extends StatefulWidget {
  const Profil(
      {super.key, required this.title, required this.connectedStudent});

  final String title;
  final Student connectedStudent;

  @override
  State<Profil> createState() => _ProfilState();
}


class _ProfilState extends State<Profil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: listViewMenu(context, widget.connectedStudent),
      ),
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.title),

        //backgroundColor: Color.fromARGB(255, 146, 99, 135),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CircleAvatar(
                backgroundImage: getStudentAvatar(widget.connectedStudent),
                minRadius: 60,
                maxRadius: 60,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 35, 0, 0),
              ),
              InfoDisplayer("Nom d'utilisateur", widget.connectedStudent.username, 1.5),
              InfoDisplayer("Mail",  widget.connectedStudent.mail, 1.5),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 35, 0, 0),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => EditProfil(
                            title: "Edition Du Profil",
                            connectedStudent: widget.connectedStudent)),
                  );
                },
                style: BASE_BUTTON_STYLE,
                child: const Text('Modifier'),
              ),
            ],
          )
        ),
      ),
    );
  }
}
