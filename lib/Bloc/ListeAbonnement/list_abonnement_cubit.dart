import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:pickasso/Entity/Abonnemment/abonnemment.dart';
import 'package:pickasso/Entity/Association/association.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'list_abonnement_state.dart';

class ListAbonnementCubit extends Cubit<ListAbonnementState> {
  ListAbonnementCubit() : super(ListAbonnementInitial());

  SupabaseClient supabase = Supabase.instance.client;

  /// Cette méthode va aller récupérer toute les association suivie par l'étudiant passée en paramètre
  Future<void> getAsso(int studentId) async{
    emit(ListAbonnementLoading());
    // On récupére toute les association
    var result = await supabase.from("association").select("*");
    List<Association> listAllAssociation =
    (result as List).map((association) => Association.fromJson(association)).toList();
    List<Association> listAssociation = List.empty(growable: true);
    // On récupére tout les id association qui sont suivie par l'étudiant
    result = await supabase.from("abonnement").select("*").eq("studentId", studentId);
    List<Abonnemment> listAbonnemment =
    (result as List).map((abonnemment) => Abonnemment.fromJson(abonnemment)).toList();
    List<int> assoIds = List.empty(growable: true);
    // On construit une liste d'Id d'association
    for(Abonnemment abonnemment in listAbonnemment){
      assoIds.add(abonnemment.assoId);
    }
    // On trie la liste de toute les association pour n'avoir que les associations suivie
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

  /// Cette méthode permet de ne plus suivre une association
  void unfollow(int assoId, int userId) async {
    Association? asso;
    if(state is ListAbonnementLoaded){
      // On change l'information dans la liste actuel pour éviter de refaire un appel a la base
      for(Association a in (state as ListAbonnementLoaded).listAssociation){
        if(a.id == assoId){
          a.isFollow = false;
        }
      }
      // On supprime la bonne ligne dans la table abonnement
      await supabase.from("abonnement").delete().match({"assoId" : assoId}).match({"studentId" : userId});
      emit(ListAbonnementLoaded((state as ListAbonnementLoaded).listAssociation,(state as ListAbonnementLoaded).idStudent));
    }
  }

  /// Cette méthode permet de suivre une association
  void follow(int assoId, int userId) async {
    Association? asso;
    if(state is ListAbonnementLoaded){
      // On change l'information dans la liste actuel pour éviter de refaire un appel a la base
      for(Association a in (state as ListAbonnementLoaded).listAssociation){
        if(a.id == assoId){
          a.isFollow = true;
        }
      }
      // On supprime la bonne ligne dans la table abonnement
      await supabase.from("abonnement").insert({"assoId" : assoId, "studentId" : userId});
      emit(ListAbonnementLoaded((state as ListAbonnementLoaded).listAssociation,(state as ListAbonnementLoaded).idStudent));
    }
  }
}
