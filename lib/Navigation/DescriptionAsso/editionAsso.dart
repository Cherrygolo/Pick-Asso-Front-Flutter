import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pickasso/Entity/Student/student.dart';
import 'package:pickasso/Utils/databaseUtils.dart';
import 'package:pickasso/Navigation/DescriptionAsso/asso_DescriptionAsso.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pickasso/Bloc/AdressSuggestion/adresse_suggestion_cubit.dart';
import 'package:pickasso/Bloc/DescriptionAsso/description_asso_cubit.dart';
import 'package:pickasso/Entity/AdressGouv/adresseGouv.dart';
import 'package:pickasso/Entity/Association/association.dart';
import 'package:pickasso/Entity/AssociationInfo/associationInfo.dart';
import 'package:pickasso/Utils/CustomWidget/PageWidget/editionAssoWidget.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';
import 'package:pickasso/Entity/Theme/theme.dart';

const supabaseUrl = databaseUtils.SUPABASE_URL;
const supabaseKey = databaseUtils.SUPABASE_KEY;
SupabaseClient supabase = Supabase.instance.client;

List<AssociationInfo> myAssoInfosToDelete = [];

class NewInfoFieldInputWrapper {
  TextEditingController labelController;
  TextEditingController valueController;

  NewInfoFieldInputWrapper(
      @required this.labelController, @required this.valueController);

  bool _isInsertable() {
    return labelController.text != "" && valueController.text != "";
  }

  void insertInfoField(int assoId) async {
    if (_isInsertable()) {
      final res = await supabase.from('associationInformation').upsert({
        'assoId': assoId,
        'infoName': labelController.text,
        'infoValue': valueController.text
      }).select();
    }
  }
}

class InfoInputFieldWrapper {
  TextEditingController inputController;
  AssociationInfo pojo;

  InfoInputFieldWrapper(@required this.inputController, @required this.pojo);

  bool haveChange() {
    return pojo.infoValue != inputController.text && inputController.text != "";
  }

  void updatePojoValue() {
    pojo.infoValue = inputController.text;
  }

  void upsertData() async {
    final res = await supabase
        .from('associationInformation')
        .upsert({'id': pojo.id, 'infoValue': pojo.infoValue}).select();
  }
}


class AssoEditionPage extends StatefulWidget {
  const AssoEditionPage({super.key, required this.title, required this.connectedStudent, required this.assoId});

  final String title;
  final int assoId;
  final Student connectedStudent;

  @override
  State<AssoEditionPage> createState() => _AssoEditionPageState();
}

class _AssoEditionPageState extends State<AssoEditionPage> {
  List<Widget> infoWidgets = [];
  List<Widget> newInfoWidgets = [];
  List<Themes> currentThemes = [];
  List<NewInfoFieldInputWrapper> newInfoAsso = [];
  DescriptionAssoState? currentState;
  BuildContext? currentBloc;
  TextEditingController imageController = TextEditingController() ;
  TextEditingController adresseController = TextEditingController() ;
  TextEditingController descriptionController = TextEditingController() ;
  ImagePicker picker = ImagePicker();
  List<String> adressSuggestion = [];

  Future<void> getImage() async {
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if(pickedFile != null){
      imageController.text = pickedFile.path;
    }
  }

  void updateAdressSugesstion(String fieldContent) async {
    List<String> res = [];
    try {
      var response = await Dio().get('https://api-adresse.data.gouv.fr/search/?q='+fieldContent.replaceAll(" ", "+"));
      List<AddresseGouv> addresses =
      (response.data['features'] as List).map((address) {
        Map<String, dynamic> res = address['properties'];
        res['x'] = address['geometry']['coordinates'][0];
        res['y'] = address['geometry']['coordinates'][1];
        return AddresseGouv.fromJson(res);
      }).toList();
      for (AddresseGouv info in addresses) {
        res.add(info.label);
      }
    } catch (e) {
      print(e);
    }
    adressSuggestion = res;
    context.read<AdresseSuggestionCubit>().updateList(adressSuggestion);
    
  }

  List<Widget> getAssoInfoWidget(Association asso) {
    List<StatelessWidget> widgets = [];
    widgets.add(DisplayInfoBlock("Description", asso.description.toString(), descriptionController, () {}, false));
    widgets.add(DisplayInfoBlockWithSuggestion("Adresse", asso.address.toString(),
        adresseController, () {}, false, adressSuggestion, (v) {updateAdressSugesstion(v);} ));
    return widgets;
  }


  Future<void> updateAsso() async {
    Association? asso;
    if (currentState is DescriptionAssoLoaded) {
      DescriptionAssoLoaded? currentState =
      this.currentState as DescriptionAssoLoaded?;
      asso = currentState!.asso;
    }
    await supabase.from("association").upsert(
        {
          'id': asso!.id ,
          'name':asso!.name ,
          'description': descriptionController.text,
          'address': adresseController.text,
        }).select();
    if (imageController.text.isNotEmpty) {
      updateImage();
    }
  }

  Future<void> updateImage() async {
    Association? asso;
    if (currentState is DescriptionAssoLoaded) {
      DescriptionAssoLoaded? currentState =
      this.currentState as DescriptionAssoLoaded?;
      asso = currentState!.asso;
    }
    String imageSupabase = "";
    String image = imageController.text;
    if(image.isNotEmpty){
      await supabase.storage.from("imageevent").upload(image, File(image));
      imageSupabase = supabase.storage.from("imageevent").getPublicUrl(image.substring(1));
    }
    await supabase.from("association").upsert(
        {
            'id': widget.assoId ,
          'avatarId': imageSupabase,
        }).select();
  }



  void updateInfoField(List<InfoInputFieldWrapper> wrappers,  List<Themes> currentThemes) {

    for (InfoInputFieldWrapper wrapper in wrappers) {
      if (wrapper.haveChange()) {
        wrapper.updatePojoValue();
        wrapper.upsertData();
      }
    }
    for (NewInfoFieldInputWrapper info in newInfoAsso) {
      info.insertInfoField(widget.assoId);
    }
    deleteAssoThemeJunction(currentThemes);
    insertNewThemeJunction(currentThemes);
    deleteAssoInfo();
    if (currentState is DescriptionAssoLoaded) {
      DescriptionAssoLoaded? currentState =
          this.currentState as DescriptionAssoLoaded?;
      currentState!.indexToHide = [];
      currentState.currentTheme = currentThemes;
    }
    updateAsso();

    context.read<DescriptionAssoCubit>().getAssoInfo(widget.assoId, widget.connectedStudent.id);
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) =>
               assoDescriptionAssoPage(title: "Pick-Asso",assoId: widget.assoId,connectedStudent: widget.connectedStudent,)),
    );
  }

  void abortUpdateInfoField() {
    if (currentState is DescriptionAssoLoaded) {
      DescriptionAssoLoaded? currentState =
          this.currentState as DescriptionAssoLoaded?;
      currentState!.indexToHide = [];
    }
    context.read<DescriptionAssoCubit>().getAssoInfo(widget.assoId, widget.connectedStudent.id);
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) =>
                 assoDescriptionAssoPage(title: "Pick-Asso",assoId: widget.assoId,connectedStudent: widget.connectedStudent,)));
  }

  void addAssoInfosToDelete(AssociationInfo assoInfo) {
    if (currentState is DescriptionAssoLoaded) {
      DescriptionAssoLoaded? currentState =
          this.currentState as DescriptionAssoLoaded?;
      currentState!.currentTheme = currentThemes;
      myAssoInfosToDelete.add(assoInfo);
      currentBloc!.read<DescriptionAssoCubit>().addIdToRemove(assoInfo.id);
      List<InfoInputFieldWrapper> wrappers = [];
      buildWidgetFromDatabase(currentState, wrappers);
      setState(() {});
    }
  }

  void buildWidgetFromDatabase(DescriptionAssoLoaded? currentState,
      List<InfoInputFieldWrapper> wrappers) {
    Association monAsso = currentState!.asso;
    List<AssociationInfo> myAssoInfos = currentState!.assoInfos;
    List<DisplayInfoBlock> maList =
        convertAssoInfoInWidget(myAssoInfos, wrappers);
    if (!infoWidgets.isEmpty) {
      infoWidgets = [];
    }
    infoWidgets.addAll(getAssoInfoWidget(monAsso));
    infoWidgets.addAll(maList);
    infoWidgets.addAll(newInfoWidgets);

  }

  void deleteAssoInfo() async {
    for (AssociationInfo info in myAssoInfosToDelete) {
      final data = await supabase
          .from('associationInformation')
          .delete()
          .match({'id': info.id});
    }
    myAssoInfosToDelete = [];
  }

  void insertNewThemeJunction(List<Themes> themes) async {
    print("Inserted theme size : "+ themes.length.toString());
    for (Themes t in themes) {
      final data = await supabase
          .from('themeAssociation')
          .upsert({'idAsso': widget.assoId, 'idTheme': t.id})
          .select();
    }
  }

  void deleteAssoThemeJunction(List<Themes> currentThemes) async {
    List<int> idTheme = [];
    for (Themes t in currentThemes) {
      idTheme.add(t.id);
    }
    final data = await supabase
        .from('themeAssociation')
        .delete()
        .not('idTheme', 'in', idTheme)
        .eq('idAsso',widget.assoId);
  }

  void createNewInfoField() {
    TextEditingController labelController = TextEditingController();
    TextEditingController valueController = TextEditingController();
    newInfoAsso.add(NewInfoFieldInputWrapper(labelController, valueController));
    Widget newWidget = NewInfoBloc(labelController, valueController);
    infoWidgets.add(newWidget);
    newInfoWidgets.add(newWidget);
    setState(() {});
  }

  List<DisplayInfoBlock> convertAssoInfoInWidget(
      List<AssociationInfo> assoInfos, List<InfoInputFieldWrapper> wrappers) {
    List<DisplayInfoBlock> widgets = [];
    if (currentState is DescriptionAssoLoaded) {
      DescriptionAssoLoaded? currentState =
          this.currentState as DescriptionAssoLoaded?;
      for (AssociationInfo assoInfo in assoInfos) {
        if (!currentState!.indexToHide.contains(assoInfo.id)) {
          TextEditingController controller = TextEditingController();
          DisplayInfoBlock newWidget = DisplayInfoBlock(
              assoInfo.infoName.toString(),
              assoInfo.infoValue.toString(),
              controller, () {
            addAssoInfosToDelete(assoInfo);
          }, true);
          newWidget.indentifyId = assoInfo.id;
          ;
          widgets.add(newWidget);

          wrappers.add(InfoInputFieldWrapper(controller, assoInfo));
        }
      }
    }
    return widgets;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DescriptionAssoCubit, DescriptionAssoState>(
      builder: (context, state) {
        if (state is DescriptionAssoInitial) {
          context.read<DescriptionAssoCubit>().getAssoInfo(widget.assoId, widget.connectedStudent.id);
          currentState = state;
          currentBloc = context;
          myAssoInfosToDelete = [];
          return loading("Chargement");
        } else if (state is DescriptionAssoLoading) {
          currentState = state;
          currentBloc = context;
          return loading("Chargement ");
        } else if (state is DescriptionAssoLoaded) {
          currentState = state;
          currentBloc = context;
          Association monAsso = state.asso;
          List<InfoInputFieldWrapper> wrappers = [];
          buildWidgetFromDatabase(state, wrappers);
          currentThemes = [];
          currentThemes.addAll(state.currentTheme);

          return Scaffold(
                    appBar: AppBar(
                      centerTitle: true,
                      title: Text(widget.title),
                      //backgroundColor: Color.fromARGB(255, 146, 99, 135),
                    ),
                    body: Column(
                      children: [
                        AssoHeader(monAsso,
                          () {
                            updateInfoField(wrappers, currentThemes);
                          },
                          () {
                            abortUpdateInfoField();
                          },
                          () {
                            getImage();
                          },
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                                  child: Column(
                                    children: infoWidgets,
                                  ),
                                ),
                                AddInfoButton(() {
                                  state.currentTheme = currentThemes;
                                  createNewInfoField();
                                }),
                                ThemeEditor(state.listThemes, currentThemes),
                              ],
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
