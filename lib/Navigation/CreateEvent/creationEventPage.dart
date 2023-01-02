import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:pickasso/Bloc/CreateEvent/create_event_cubit.dart';
import 'package:pickasso/Navigation/menuNavigation.dart';
import 'package:pickasso/Utils/CustomWidget/PageWidget/creationEventPageWidget.dart';
import 'package:pickasso/Utils/colors.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';
import 'package:pickasso/Entity/Student/student.dart';

class CreationEvent extends StatefulWidget {
  const CreationEvent(
      {super.key, required this.title, required this.connectedStudent});

  final String title;
  final Student connectedStudent;

  @override
  State<CreationEvent> createState() => _CreationEventState();
}

class _CreationEventState extends State<CreationEvent> {
  TextEditingController nomEvenementController = TextEditingController();
  TextEditingController datePickController = TextEditingController();
  TextEditingController hourPickController = TextEditingController();
  TextEditingController nbPlaceController = TextEditingController();
  TextEditingController prixController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController imageController = TextEditingController();
  ImagePicker picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateEventCubit, CreateEventState>(
      builder: (context, state) {
        if (state is CreateEventRefresh) {
          return Scaffold(
            drawer: Drawer(
              child: listViewMenu(context, widget.connectedStudent),
            ),
            appBar: AppBar(
              centerTitle: true,
              title: Text(widget.title),
              backgroundColor: PICKASSO_PURPLE_MATERIAL_COLOR,
            ),
            body: SingleChildScrollView(
              child: SafeArea(
                child: Column(
                  children: [
                    if (state.errorMessage.isNotEmpty)
                      const Padding(padding: EdgeInsets.all(10.0)),
                    if (state.errorMessage.isNotEmpty)
                      texteColored(state.errorMessage, Colors.red),
                    if (state.confirmMessage.isNotEmpty)
                      const Padding(padding: EdgeInsets.all(10.0)),
                    if (state.confirmMessage.isNotEmpty)
                      texteColored(state.confirmMessage, Colors.green),
                    const Padding(padding: EdgeInsets.all(10.0)),
                    texte("Nom de l'évènement : ", true),
                    const Padding(padding: EdgeInsets.all(10.0)),
                    textField("", 40, 350, nomEvenementController, false, 1),
                    const Padding(padding: EdgeInsets.all(10.0)),
                    texte("Date : ", true),
                    const Padding(padding: EdgeInsets.all(10.0)),
                    Row(
                      children: [
                        const Padding(padding: EdgeInsets.all(10.0)),
                        // Partie pour la selection de la date
                        Flexible(
                          child: SizedBox(
                            width: 220,
                            height: 40,
                            child: TextField(
                              decoration: decorationTextField(),
                              readOnly: true,
                              onTap: () async {
                                DateTime? pickedDate = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    locale: const Locale("fr"),
                                    firstDate: DateTime(2000),
                                    lastDate: DateTime(3000));

                                if (pickedDate != null) {
                                  // Formatage de la date
                                  String formattedDate =
                                      DateFormat('dd/MM/yyyy')
                                          .format(pickedDate);
                                  setState(() {
                                    datePickController.text =
                                        formattedDate;
                                  });
                                }
                              },
                              controller: datePickController,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Padding(padding: EdgeInsets.all(10.0)),
                    texte("Heure : ", false),
                    const Padding(padding: EdgeInsets.all(10.0)),
                    Row(
                      children: [
                        const Padding(padding: EdgeInsets.all(10.0)),
                        // Partie de la selection de l'heure
                        Flexible(
                          child: SizedBox(
                            width: 220,
                            height: 40,
                            child: TextField(
                              decoration: decorationTextField(),
                              readOnly: true,
                              onTap: () async {
                                TimeOfDay? pickedTime = await showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.now(),
                                );
                                // Construction d'une chaine de caractère grace au valeur
                                if (pickedTime != null) {
                                  String hour = "${pickedTime.hour}";
                                  String min = "${pickedTime.minute}";
                                  if (pickedTime.hour < 10) {
                                    hour = "0$hour";
                                  }
                                  if (pickedTime.minute < 10) {
                                    min = "0$min";
                                  }
                                  String formattedTime = "$hour:$min";
                                  setState(() {
                                    hourPickController.text =
                                        formattedTime;
                                  });
                                }
                              },
                              controller: hourPickController,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Padding(padding: EdgeInsets.all(10.0)),
                    texte("Image : ", false),
                    const Padding(padding: EdgeInsets.all(10.0)),
                    // Récupération de l'image dans la galerie
                    ElevatedButton(
                      onPressed: () async {
                        final XFile? pickedFile = await picker.pickImage(
                            source: ImageSource.gallery);
                        if (pickedFile != null) {
                          imageController.text = pickedFile.path;
                          context
                              .read<CreateEventCubit>()
                              .refresh(state.errorMessage, pickedFile.path);
                        }
                      },
                      style: BASE_BUTTON_STYLE,
                      child: const Text('Ajouter une image...'),
                    ),
                    if (state.pathImage.isNotEmpty)
                      Row(
                        children: [
                          const Padding(padding: EdgeInsets.all(10.0)),
                          Flexible(
                            child: SizedBox(
                              width: 350,
                              height: 300,
                              child: Image(
                                image: FileImage(File(state.pathImage)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    const Padding(padding: EdgeInsets.all(10.0)),
                    texte("Description : ", true),
                    const Padding(padding: EdgeInsets.all(10.0)),
                    textField("", 100, 350, descriptionController, false, 10),
                    const Padding(padding: EdgeInsets.all(10.0)),
                    nbPlaceEtPrixText(nbPlaceController, prixController),
                    const Padding(padding: EdgeInsets.all(10.0)),
                    ElevatedButton(
                      onPressed: () {
                        context.read<CreateEventCubit>().checkData(
                            widget.connectedStudent.assoId!,
                            nomEvenementController.text,
                            datePickController.text,
                            hourPickController.text,
                            nbPlaceController.text,
                            prixController.text,
                            descriptionController.text,
                            imageController.text);
                      },
                      style: BASE_BUTTON_STYLE,
                      child: const Text('Créer l\'évènement'),
                    ),
                  ],
                ),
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
