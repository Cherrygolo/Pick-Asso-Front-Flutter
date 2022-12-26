import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pickasso/Navigation/Profil/profilPage.dart';
import 'package:pickasso/Utils/databaseUtils.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../Entity/Student/student.dart';
import '../../Utils/CustomWidget/PageWidget/profilWidget.dart';
import '../../Utils/CustomWidget/commonWidget.dart';
import '../../Utils/Utils.dart';
import '../../Utils/colors.dart';

const supabaseUrl = databaseUtils.SUPABASE_URL;
const supabaseKey = databaseUtils.SUPABASE_KEY;
SupabaseClient supabase = Supabase.instance.client;

class EditProfil extends StatefulWidget {
  const EditProfil(
      {super.key, required this.title, required this.connectedStudent});

  final String title;
  final Student connectedStudent;

  @override
  State<EditProfil> createState() => _EditProfilState();
}

class _EditProfilState extends State<EditProfil> {

  TextEditingController imageController = TextEditingController() ;
  TextEditingController nameController = TextEditingController() ;
  ImagePicker picker = ImagePicker();

  void updateUser() {
    updateImage();
    updateUserData();
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => Profil(
              title: "Profil",
              connectedStudent: widget.connectedStudent)),
    );
  }

  void updateUserData() async {

    await supabase
        .from("student")
        .update({"username" : nameController.text})
        .eq("id", widget.connectedStudent.id);
    widget.connectedStudent.username = nameController.text;
  }



  Future<void> updateImage() async {
    String imageSupabase = "";
    String image = imageController.text;
    if(image.isNotEmpty) {
      await supabase.storage.from("imageevent").upload(image, File(image));
      imageSupabase = supabase.storage.from("imageevent").getPublicUrl(image.substring(1));
      await supabase
          .from('student')
          .update({ 'avatarId': ''+imageSupabase })
          .eq('id' , widget.connectedStudent.id);
      widget.connectedStudent.avatarId = imageSupabase;
    }
  }


  Future<void> getImage() async {
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if(pickedFile != null){
      imageController.text = pickedFile.path;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                ElevatedButton(
                  onPressed: () { getImage(); },
                  style: BASE_BUTTON_STYLE,
                  child: const Text('Choisir une image'),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 35, 0, 0),
                ),
                InputField(nameController, "Nom d'utilisateur",  widget.connectedStudent.username, 1.5),
                InfoDisplayer("Mail",  widget.connectedStudent.mail, 1.5),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 35, 0, 0),
                ),
                ElevatedButton(
                  onPressed: () {
                   updateUser();
                  },
                  style: BASE_BUTTON_STYLE,
                  child: const Text('Sauvegarder'),
                ),
              ],
            )
        ),
      ),
    );
  }
}
