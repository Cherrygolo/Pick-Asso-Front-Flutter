import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:pickasso/Entity/Association/association.dart';
import 'package:pickasso/Entity/Theme/theme.dart';
import 'package:pickasso/Entity/ThemeAssociation/themeAssociation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'recherche_association_state.dart';

class RechercheAssociationCubit extends Cubit<RechercheAssociationState> {
  RechercheAssociationCubit() : super(RechercheAssociationInitial());

  SupabaseClient supabase = Supabase.instance.client;

  /// Cette méthode permet de récupérer toute les associations disponible dans la base de donnée
  /// Et va également récupérer tout les themes d'associations disponible
  void getAllAssos() async {
    emit(RechercheAssociationLoading());
    final result = await supabase.from("association").select("*");
    List<Association> listAssociation =
    (result as List).map((association) => Association.fromJson(association)).toList();
    final themesResult = await supabase.from("theme").select("*");
    List<Themes> listTheme = (themesResult as List).map((themes) => Themes.fromJson(themes)).toList();
    emit(RechercheAssociationLoaded(listAssociation,listAssociation,listTheme));
  }

  /// Cette méthode permet de trier la liste des associations par rapport au nom passé en paramètre
  void getAssosByName(List<Association> association,List<Themes> themes,String name) async {
    emit(RechercheAssociationLoading());
    List<Association> sorted = List.empty(growable: true);
    for(Association asso in association){
      if(asso.name.toUpperCase().contains(name.toUpperCase())){
        sorted.add(asso);
      }
    }
    emit(RechercheAssociationLoaded(association,sorted,themes));
  }

  /// Cette méthode permet de trier la liste des associations par rapport a une liste de theme selectionnée
  void getAssosByTheme(List<Association> association,List<Themes> themes,List<Themes> selectedThemes) async{
    emit(RechercheAssociationLoading());
    List<int> idAsso = List.empty(growable: true);
    List<Association> filtered = List.empty(growable: true);
    // On parcours tout les thèmes séléctionnée
    for(Themes t in selectedThemes){
      // On récupére tout les id d'association qui possède ce theme
      var result = await supabase.from("themeAssociation").select("*").eq("idTheme", t.id);
      List<ThemeAssociation> themeAssoSelected = (result as List).map((themeAssociation) => ThemeAssociation.fromJson(themeAssociation)).toList();
      // On parcours tout les id d'association qui possède ce thème
      for(ThemeAssociation t in themeAssoSelected){
        for(Association asso in association){
          // On trie les asso par rapport a leur id asso
          if(t.idAsso == asso.id){
            idAsso.add(t.idAsso);
            filtered.add(asso);
          }
        }
      }
    }
    emit(RechercheAssociationLoaded(association,filtered,themes));
  }
}
