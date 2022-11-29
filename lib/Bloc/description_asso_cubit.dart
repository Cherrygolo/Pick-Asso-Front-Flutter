import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pickasso/Entity/association.dart';
import 'package:pickasso/Entity/associationInfo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'description_asso_state.dart';

class DescriptionAssoCubit extends Cubit<DescriptionAssoState> {

  SupabaseClient supabase = Supabase.instance.client;

  DescriptionAssoCubit() : super(DescriptionAssoInitial());

  void getAssoInfo() async {
    emit(DescriptionAssoLoading());
    final resultAsso = await supabase.from("association").select("*").filter("name", "eq", "Asso Test");
    List<Association> assos = (resultAsso as List).map((asso) => Association.fromJson(asso)).toList();
    print(assos.length);
    for (var a in assos) {
      print(a.name);
      print(a.avatarId);
    }
    Association myAsso = assos.first;
    final resultAssoInfo = await supabase.from("associationInformation").select("*").filter("assoId", "eq", myAsso.id.toString());
    List<AssociationInfo> assoInfos = (resultAssoInfo as List).map((assoInfo) => AssociationInfo.fromJson(assoInfo)).toList();
    List<int> idToHide = [];
    emit(DescriptionAssoLoaded(myAsso, assoInfos, idToHide));
  }

  void addIdToRemove(int id) {
    Association newAsso = (this.state as DescriptionAssoLoaded).asso;
    List<AssociationInfo> assoInfo = (this.state as DescriptionAssoLoaded).assoInfos;
    List<int> newList = (this.state as DescriptionAssoLoaded).indexToHide;
    newList.add(id);
    emit(DescriptionAssoLoaded(newAsso, assoInfo, newList));
  }

  void updateAssoInfo() async {
    final resultAsso = await supabase.from("association").select("*").filter("name", "eq", "Asso Test");
    List<Association> assos = (resultAsso as List).map((asso) => Association.fromJson(asso)).toList();
    print(assos.length);
    for (var a in assos) {
      print(a.name);
    }
    Association myAsso = assos.first;
    final resultAssoInfo = await supabase.from("associationInformation").select("*").filter("assoId", "eq", myAsso.id.toString());
    List<AssociationInfo> assoInfos = (resultAssoInfo as List).map((assoInfo) => AssociationInfo.fromJson(assoInfo)).toList();
    List<int> idToHide = (this.state as DescriptionAssoLoaded).indexToHide;
    emit(DescriptionAssoLoaded(myAsso, assoInfos, idToHide));
  }

}
