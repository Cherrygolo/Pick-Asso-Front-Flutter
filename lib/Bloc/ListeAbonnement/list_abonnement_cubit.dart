import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pickasso/Entity/Abonnemment/abonnemment.dart';
import 'package:pickasso/Entity/Association/association.dart';
import 'package:pickasso/Entity/Student/student.dart';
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
    result = await supabase.from("abonnement").select("*").eq("studentId", studentId);
    List<Abonnemment> listAbonnemment =
    (result as List).map((abonnemment) => Abonnemment.fromJson(abonnemment)).toList();
    List<int> assoIds = List.empty(growable: true);
    for(Abonnemment abonnemment in listAbonnemment){
      assoIds.add(abonnemment.assoId);
    }
    for(Association association in listAllAssociation){
      if(assoIds.contains(association.id)){
        association.isFollow = true;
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

  void unfollow(int assoId, int userId) async {
    Association? asso;
    if(state is ListAbonnementLoaded){
      for(Association a in (state as ListAbonnementLoaded).listAssociation){
        if(a.id == assoId){
          a.isFollow = false;
        }
      }
      await supabase.from("abonnement").delete().match({"assoId" : assoId}).match({"studentId" : userId});
      emit(ListAbonnementLoaded((state as ListAbonnementLoaded).listAssociation,(state as ListAbonnementLoaded).idStudent));
    }
  }

  void follow(int assoId, int userId) async {
    Association? asso;
    if(state is ListAbonnementLoaded){
      for(Association a in (state as ListAbonnementLoaded).listAssociation){
        if(a.id == assoId){
          a.isFollow = true;
        }
      }
      await supabase.from("abonnement").insert({"assoId" : assoId, "studentId" : userId});
      emit(ListAbonnementLoaded((state as ListAbonnementLoaded).listAssociation,(state as ListAbonnementLoaded).idStudent));
    }
  }
}
