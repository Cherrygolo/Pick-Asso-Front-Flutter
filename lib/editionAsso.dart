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
import 'Utils/CustomWidget/commonWidget.dart';

const supabaseUrl = databaseUtils.SUPABASE_URL;
const supabaseKey = databaseUtils.SUPABASE_KEY;
SupabaseClient supabase = Supabase.instance.client;

class NewFInfoFieldInputWrapper {
  TextEditingController labelController;
  TextEditingController valueController;

  NewFInfoFieldInputWrapper(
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
      "Description", asso.description.toString(), TextEditingController()));
  widgets.add(DisplayInfoBlock(
      "Adresse", asso.address.toString(), TextEditingController()));
  return widgets;
}

List<DisplayInfoBlock> convertAssoInfoInWidget(
    List<AssociationInfo> assoInfos, List<InfoInputFieldWrapper> wrappers) {
  List<DisplayInfoBlock> widgets = [];
  for (AssociationInfo assoInfo in assoInfos) {
    TextEditingController controller = TextEditingController();
    widgets.add(DisplayInfoBlock(assoInfo.infoName.toString(),
        assoInfo.infoValue.toString(), controller));
    wrappers.add(InfoInputFieldWrapper(controller, assoInfo));
  }
  return widgets;
}

class AssoEditionPage extends StatefulWidget {
  const AssoEditionPage({super.key, required this.title});

  final String title;

  @override
  State<AssoEditionPage> createState() => _AssoEditionPageState();
}

class _AssoEditionPageState extends State<AssoEditionPage> {
  void updateInfoField(List<InfoInputFieldWrapper> wrappers) {
    for (InfoInputFieldWrapper wrapper in wrappers) {
      if (wrapper.haveChange()) {
        wrapper.updatePojoValue();
        wrapper.upsertData();
      }
    }
    for (NewFInfoFieldInputWrapper info in newInfoAsso) {
      info.insertInfoField();
    }

    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) =>
              const assoDescriptionAssoPage(title: "Pick-Asso")),
    );
  }

  List<Widget> infoWidgets = [];
  List<NewFInfoFieldInputWrapper> newInfoAsso = [];

  void createNewInfoField(List<Widget> widgets) {
    TextEditingController labelController = TextEditingController();
    TextEditingController valueController = TextEditingController();
    newInfoAsso
        .add(NewFInfoFieldInputWrapper(labelController, valueController));
    widgets.add(NewInfoBloc(labelController, valueController));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DescriptionAssoCubit(),
      child: BlocBuilder<DescriptionAssoCubit, DescriptionAssoState>(
        builder: (context, state) {
          if (state is DescriptionAssoInitial) {
            context.read<DescriptionAssoCubit>().getAssoInfo();
            return loading("Chargement");
          } else if (state is DescriptionAssoLoading) {
            return loading("Chargement ");
          } else if (state is DescriptionAssoLoaded) {
            Association monAsso = state.asso;
            List<AssociationInfo> myAssoInfos = state.assoInfos;
            List<InfoInputFieldWrapper> wrappers = [];

            List<DisplayInfoBlock> maList =
                convertAssoInfoInWidget(myAssoInfos, wrappers);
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
                  AssoHeader(monAsso.name.toString(), () {
                    updateInfoField(wrappers);
                  }),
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
      ),
    );
  }
}
