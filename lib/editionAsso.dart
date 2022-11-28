import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Navigation/filActualiteWidget.dart';

import 'package:pickasso/Utils/databaseUtils.dart';
import 'package:pickasso/asso_DescriptionAsso.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'Bloc/description_asso_cubit.dart';
import 'Entity/association.dart';
import 'Entity/associationInfo.dart';
import 'Utils/CustomWidget/PageWidget/editionAssoWidget.dart';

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

  void insertInfoField() async {
    if (_isInsertable()) {
      final res = await supabase.from('associationInformation').upsert({
        'assoId': '2',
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

List<Widget> getAssoInfoWidget(Association asso) {
  List<StatelessWidget> widgets = [];
  widgets.add(DisplayInfoBlock(
      "Description", asso.description.toString(), TextEditingController(), (){}, false));
  widgets.add(DisplayInfoBlock(
      "Adresse", asso.address.toString(), TextEditingController(), (){}, false));
  return widgets;
}

class AssoEditionPage extends StatefulWidget {
  const AssoEditionPage({super.key, required this.title});

  final String title;

  @override
  State<AssoEditionPage> createState() => _AssoEditionPageState();
}

class _AssoEditionPageState extends State<AssoEditionPage> {

  List<Widget> infoWidgets = [];
  List<NewInfoFieldInputWrapper> newInfoAsso = [];


  void updateInfoField(List<InfoInputFieldWrapper> wrappers, DescriptionAssoLoaded state) {
    for (InfoInputFieldWrapper wrapper in wrappers) {
      if (wrapper.haveChange()) {
        wrapper.updatePojoValue();
        wrapper.upsertData();
      }
    }
    for (NewInfoFieldInputWrapper info in newInfoAsso) {
      info.insertInfoField();
    }
    deleteAssoInfo();
    state.indexToHide = [];
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) =>
              const assoDescriptionAssoPage(title: "Pick-Asso")),
    );
  }

  void abortUpdateInfoField(DescriptionAssoLoaded state){
    state.indexToHide = [];
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) =>
          const assoDescriptionAssoPage(title: "Pick-Asso")
      )
    );
  }

  void addAssoInfosToDelete(AssociationInfo asso, BuildContext bloc, DescriptionAssoLoaded state) {
    myAssoInfosToDelete.add(asso);
    bloc.read<DescriptionAssoCubit>().addIdToRemove(asso.id);
    Association monAsso = state.asso;
    List<AssociationInfo> myAssoInfos = state.assoInfos;
    List<InfoInputFieldWrapper> wrappers = [];

    List<DisplayInfoBlock> maList =
    convertAssoInfoInWidget(myAssoInfos, wrappers, context, state.indexToHide, state);
    infoWidgets = [];
    if (infoWidgets.isEmpty) {
      infoWidgets.addAll(getAssoInfoWidget(monAsso));
      infoWidgets.addAll(maList);
    }
    setState(() {});
  }

  void deleteAssoInfo() async {
    for (AssociationInfo info in myAssoInfosToDelete) {
      final data = await supabase
          .from('associationInformation')
          .delete()
          .match({ 'id': info.id });
    }
  }

  void createNewInfoField(List<Widget> widgets) {
    TextEditingController labelController = TextEditingController();
    TextEditingController valueController = TextEditingController();
    newInfoAsso.add(NewInfoFieldInputWrapper(labelController, valueController));
    widgets.add(NewInfoBloc(labelController, valueController));
    setState(() {});
  }

  List<DisplayInfoBlock> convertAssoInfoInWidget(
      List<AssociationInfo> assoInfos, List<InfoInputFieldWrapper> wrappers, BuildContext bloc, List<int> idToHide, DescriptionAssoLoaded state) {
    List<DisplayInfoBlock> widgets = [];
    for (AssociationInfo assoInfo in assoInfos) {
      if (!idToHide.contains(assoInfo.id)) {
        TextEditingController controller = TextEditingController();
        DisplayInfoBlock newWidget = DisplayInfoBlock(
            assoInfo.infoName.toString(),
            assoInfo.infoValue.toString(), controller, () {
          addAssoInfosToDelete(assoInfo, bloc, state);
        }, true);
        newWidget.indentifyId = assoInfo.id;
        ;
        widgets.add(newWidget);

        wrappers.add(InfoInputFieldWrapper(controller, assoInfo));
      }
    }
    return widgets;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DescriptionAssoCubit, DescriptionAssoState>(
      builder: (context, state) {
        if (state is DescriptionAssoInitial) {
          myAssoInfosToDelete = [];
          context.read<DescriptionAssoCubit>().getAssoInfo();
          return loading("Chargement");
        } else if (state is DescriptionAssoLoading) {
          return loading("Chargement ");
        } else if (state is DescriptionAssoLoaded) {
          Association monAsso = state.asso;
          List<AssociationInfo> myAssoInfos = state.assoInfos;
          List<InfoInputFieldWrapper> wrappers = [];

          List<DisplayInfoBlock> maList =
              convertAssoInfoInWidget(myAssoInfos, wrappers, context, state.indexToHide, state);
          if (infoWidgets.isEmpty) {
            infoWidgets.addAll(getAssoInfoWidget(monAsso));
            infoWidgets.addAll(maList);
          }

          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: Text(widget.title),
              //backgroundColor: Color.fromARGB(255, 146, 99, 135),
            ),
            body: Column(
              children: [
                AssoHeader(monAsso.name.toString(), (){updateInfoField(wrappers, state);},
            (){abortUpdateInfoField(state);}),
                Flexible(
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
                          createNewInfoField(infoWidgets);
                        }),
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
