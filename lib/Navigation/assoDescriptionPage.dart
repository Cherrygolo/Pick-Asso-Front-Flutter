import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Utils/databaseUtils.dart';
import 'package:pickasso/Navigation/assoEditionPage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pickasso/Bloc/description_asso_cubit.dart';
import 'package:pickasso/Entity/association.dart';
import 'package:pickasso/Entity/associationInfo.dart';
import 'package:pickasso/Utils/CustomWidget/PageWidget/asso_DescriptionAssoWidget.dart';
import 'package:pickasso/Utils/CustomWidget/commonWidget.dart';

import 'package:pickasso/Entity/student.dart';

const supabaseUrl = databaseUtils.SUPABASE_URL;
const supabaseKey = databaseUtils.SUPABASE_KEY;
SupabaseClient supabase = Supabase.instance.client;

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

/*class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomMaterialApp(AssoDescriptionPage(
      title: "Pick-Asso",
      connectedStudent: state.connectedStudent,
    ));
  }
}*/

class AssoDescriptionPage extends StatefulWidget {
  const AssoDescriptionPage({super.key, required this.title});

  final String title;

  @override
  State<AssoDescriptionPage> createState() => _AssoDescriptionState();
}

class _AssoDescriptionState extends State<AssoDescriptionPage> {
  void goToEdition() {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => const AssoEditionPage(title: "Pick-Asso")),
    );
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
            print(state.asso.avatarId);
            List<AssociationInfo> myAssoInfos = state.assoInfos;
            List<Widget> infoWidgets = [];
            infoWidgets.addAll(getAssoInfoWidget(monAsso));
            infoWidgets.addAll(convertAssoInfoInWidget(myAssoInfos));

            return Scaffold(
              appBar: AppBar(
                centerTitle: true,
                title: Text(widget.title),
                //backgroundColor: Color.fromARGB(255, 146, 99, 135),
              ),
              body: Column(
                children: [
                  AssoHeader(monAsso.name.toString(), () {
                    goToEdition();
                  }, monAsso.avatarId.toString()),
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
      ),
    );
  }
}
