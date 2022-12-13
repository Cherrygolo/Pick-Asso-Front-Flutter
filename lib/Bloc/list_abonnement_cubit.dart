import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pickasso/Entity/abonnemment.dart';
import 'package:pickasso/Entity/association.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'list_abonnement_state.dart';

class ListAbonnementCubit extends Cubit<ListAbonnementState> {
  ListAbonnementCubit() : super(ListAbonnementInitial());

  SupabaseClient supabase = Supabase.instance.client;

  Future<void> getAsso(int studentId) async{
    emit(ListAbonnementLoading());
    var result = await supabase.from("association").select("*");
    List<Association> listAllAssociation =
    (result as List).map((association) => Association.fromJson(association)).toList();
    List<Association> listAssociation = List.empty(growable: true);
    result = await supabase.from("abonnement").select("*");
    List<Abonnemment> listAbonnemment =
    (result).map((abonnemment) => Abonnemment.fromJson(abonnemment)).toList();
    List<int> assoIds = List.empty(growable: true);
    for(Abonnemment abonnemment in listAbonnemment){
      assoIds.add(abonnemment.assoId);
    }
    for(Association association in listAllAssociation){
      if(assoIds.contains(association.id)){
        listAssociation.add(association);
      }
    }
    emit(ListAbonnementLoaded(listAssociation, studentId));
  }

  Future<void> refresh() async {
    if (state is ListAbonnementLoaded){
      getAsso((state as ListAbonnementLoaded).idStudent);
    }
  }
}
