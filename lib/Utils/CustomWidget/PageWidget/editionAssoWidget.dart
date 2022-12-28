import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:pickasso/Bloc/AdressSuggestion/adresse_suggestion_cubit.dart';
import 'package:pickasso/Entity/Association/association.dart';
import 'package:pickasso/Entity/Theme/theme.dart';
import 'package:pickasso/Utils/colors.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';

class AssoHeader extends StatelessWidget {

  Association asso;

  VoidCallback saveMethod;

  VoidCallback abortMethod;

  VoidCallback uploadImageMethod;

  AssoHeader(@required this.asso, @required this.saveMethod, @required this.abortMethod, @required this.uploadImageMethod);

  @override
  Widget build(BuildContext context) {
    return Center(
      child : Container (
         decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(0),
            boxShadow: const [
              BoxShadow(
                  color: Colors.grey,
                  blurRadius: 5,
                  spreadRadius: 1,
                  offset: Offset(4, 4)
              ),
            ],
            color: Colors.white,
          ),
         child : Padding (
           padding: const EdgeInsets.fromLTRB(0,15, 0,15),
           child: Row (
             mainAxisAlignment: MainAxisAlignment.center,
             crossAxisAlignment: CrossAxisAlignment.center,
             children : [
               Expanded(
                 child: Column(
                   children : [
                     Text(
                         overflow: TextOverflow.clip,
                         this.asso.name.toString(),
                         textScaleFactor: 3.5,
                         textAlign: TextAlign.left,
                         style: TextStyle(
                           color: PICKASSO_RED_COLOR,
                           decoration: TextDecoration.underline,
                         )
                     ),
                     Row(
                       children: [
                         Padding(padding: const EdgeInsets.fromLTRB(25,0, 0,15)),
                         ElevatedButton(
                           style: BASE_BUTTON_STYLE,
                           onPressed: saveMethod,
                           child: const Text('Sauvegarder'),
                         ),
                         Padding(padding: const EdgeInsets.fromLTRB(15,0, 0,15)),
                         ElevatedButton(
                           style: DANGER_BUTTON_STYLE,
                           onPressed: abortMethod,
                           child: const Text('Annuler'),
                         )
                       ],
                     )

                   ] ,
                 ),
               ),
               Padding(padding: const EdgeInsets.fromLTRB(50,0, 0,0)),
               Column(
                 children: [
                   ClickableImage(50, 50, this.asso.avatarId.toString()),
                   ElevatedButton(
                       style: BASE_BUTTON_STYLE,
                       onPressed: uploadImageMethod,
                       child: const Text("Choisir")
                   ),
                 ],
               ),
               Padding(padding: const EdgeInsets.fromLTRB(30,0, 0,0)),
             ],
           ),
      ),


      ),

      );
  }
}

class DisplayInfoBlock extends StatelessWidget {

  DisplayInfoBlock(@required this.label, @required this.content, @required this.controller, @required this.deleteMethod, this.deletableField);

  String label;
  String content;
  TextEditingController controller;
  VoidCallback deleteMethod;
  bool deletableField = false;
  int? indentifyId;
  double textScaleFactor = 1.2;

  @override
  Widget build(BuildContext context) {
    List<Widget> body = [];
    body.add(InfoLabel(label, textScaleFactor));
    body.add(InfoContent(content, controller, (){}));
    if (deletableField) {
      body.add(RemoveInfoButton(deleteMethod));
    }
    return Column(
      children: [
         Padding(
           padding: const EdgeInsets.fromLTRB(0,4, 0,4),
           child : Column (
            children: [
              Row (
                children: body,
              ),
            ],
           ),
         ),
        const Divider(
          color: PICKASSO_RED_COLOR,
          height: 10.0,
          thickness: 2.0,
        ),
      ],
    );
  }
}

class DisplayInfoBlockWithSuggestion extends StatelessWidget {

  DisplayInfoBlockWithSuggestion(@required this.label, @required this.content, @required this.controller, @required this.deleteMethod, this.deletableField, this.suggestion, this.onChangeMethod);

  String label;
  String content;
  TextEditingController controller;
  VoidCallback deleteMethod;
  Function onChangeMethod;
  bool deletableField = false;
  int? indentifyId;
  List<String> suggestion;

  double textScaleFactor = 1.2;

  @override
  Widget build(BuildContext context) {
    List<Widget> body = [];
    body.add(InfoLabel(label, textScaleFactor));
    body.add(InfoContent(content, controller, onChangeMethod));
    if (deletableField) {
      body.add(RemoveInfoButton(deleteMethod));
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(0,4, 0,4),
          child : Column (
            children: [
              Row (
                children: body,
              ),
            ],
          ),
        ),
        RecomandedAddress(
          controller: this.controller,
        ),

        const Divider(
          color: PICKASSO_RED_COLOR,
          height: 10.0,
          thickness: 2.0,
        ),
      ],
    );
  }
}

class RecomandedAddress extends StatefulWidget {

  final suggestion;
  final controller;


  const RecomandedAddress({Key? key, this.suggestion, this.controller}) : super(key: key);

  @override
  State<RecomandedAddress> createState() => _RecomandedAddressState(this.controller);
}

class _RecomandedAddressState extends State<RecomandedAddress> {

  TextEditingController controller;

  _RecomandedAddressState(@required this.controller);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdresseSuggestionCubit, List<String>>(
  builder: (context, state) {
    double customHeight = 100;
    if (controller.text == "" || state.isEmpty) { customHeight = 0;}
    return SizedBox(
      height: customHeight,
      child: ListView.builder(
        itemCount: state.length,
        prototypeItem: ListTile(
          title: Text("Ma list"),
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {controller.text = state[index]; context.read<AdresseSuggestionCubit>().updateList([]);},
            child: ListTile(
              title: Text(state[index]),
            ),
          );
        },
      ),
    );
  },
);
  }
}


class NewInfoBloc extends StatelessWidget {

  TextEditingController labelController;
  TextEditingController valueController;

  NewInfoBloc(@required this.labelController, @required this.valueController);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(0,15,0,15),
          child : Column (
            children: [
              Row (
                children: [
                  Expanded(
                      child: InputField(labelController, "", (v){})
                  ),
                  Text(":"),
                  Expanded(
                      child: InputField(valueController, "" , (v){})
                  ),
                ],
              ),
            ],
          ),
        ),
        const Divider(
          color: PICKASSO_RED_COLOR,
          height: 10.0,
          thickness: 2.0,
        ),
      ],
    );
  }
}

class InfoLabel extends StatelessWidget {

  InfoLabel(@required this.label, @required this.textScale);

  String label;
  double textScale;

  Widget build (BuildContext context) {
    return
      Text(
        label + " : ",
        overflow: TextOverflow.clip,
        textScaleFactor: textScale,
        style: TextStyle(
          color: PICKASSO_RED_COLOR,
          fontWeight: FontWeight.bold,
        )
      );
  }
}

class InfoContent extends StatelessWidget {

  InfoContent(@required this.content, @required this.controller, this.onChangeMethod);

  String content;
  TextEditingController controller;
  Function onChangeMethod;

  Widget build (BuildContext context) {
    return
      Expanded(
        child: InputField(controller, content, onChangeMethod)
      );
  }
}

class InputField extends StatelessWidget {
  InputField(@required this.controller, @required this.content, this.onChangeMethod);

  final String content;
  final TextEditingController controller;
  Function onChangeMethod;

  @override
  Widget build(BuildContext context) {
    controller.text = content;
    return GestureDetector(
      child: Container(
        child: Padding (
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              TextField(
                minLines: 1,
                maxLines: 500,
                onChanged: (v) {onChangeMethod(v);},
                controller: controller,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                        width: 3, color: Color.fromRGBO(250, 155, 70, 100)),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                        width: 3, color: Color.fromRGBO(250, 155, 70, 100)),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  filled: true,
                  fillColor: const Color.fromRGBO(218, 218, 218, 100),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AddInfoButton extends StatelessWidget {

  AddInfoButton(@required this.addMethod);

  VoidCallback addMethod;


  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.fromLTRB(15,15,15,15),
        child : ElevatedButton(
          onPressed: addMethod,
          child: Icon(Icons.add_sharp , color: Colors.white),
          style: ElevatedButton.styleFrom(
            shape: CircleBorder(),
            padding: EdgeInsets.all(20),
            backgroundColor: PICKASSO_MATERIAL_COLOR_ORANGE, // <-- Button color
          ),
        ),
    );
  }

}

class RemoveInfoButton extends StatelessWidget {

  RemoveInfoButton(@required this.removeMethod);

  VoidCallback removeMethod;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: removeMethod,
        child: Icon(Icons.remove, color: Colors.white),
        style: ElevatedButton.styleFrom(
          shape: CircleBorder(),
          padding: EdgeInsets.all(7),
          backgroundColor: PICKASSO_RED_COLOR, // <-- Button color
        ),
    );
  }

}

class ThemeEditor extends StatelessWidget {

  List<Themes> allThemes;
  List<Themes> currentThemes;

  ThemeEditor(@required this.allThemes, this.currentThemes);

  @override
  Widget build(BuildContext context) {
    final items  = allThemes.map((theme) => MultiSelectItem<Themes>(theme, theme.theme)).toList();
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 15, 0, 0),
            ),
            const Divider(
              color: Colors.black,
              height: 10.0,
              thickness: 2.0,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 15, 0, 15),
            ),
            Text("Thème de l'association",
                textScaleFactor: 2,
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: PICKASSO_RED_COLOR,
                  decoration: TextDecoration.underline,
                )),
            Padding(padding: const EdgeInsets.fromLTRB(0, 15, 0, 10)),
            SizedBox(
              width: 350,
              child: MultiSelectDialogField(
                initialValue: currentThemes,
                items: items,
                title: const Text("Thèmes"),
                selectedColor: PICKASSO_MATERIAL_COLOR_ORANGE,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(218, 218, 218, 100),
                  borderRadius: const BorderRadius.all(Radius.circular(40)),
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
                  currentThemes.removeWhere((element) => true);
                  print("Theme size : "+currentThemes.length.toString());
                  for (Themes t in results) {
                    print("Mes themes : "+t.theme);
                    currentThemes.add(t);
                  }
                  print("Theme size : "+currentThemes.length.toString());
                },
              ),
            ),
            Padding(padding: const EdgeInsets.fromLTRB(0, 15, 0, 25)),
          ],
        );
  }
}




