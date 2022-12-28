import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:pickasso/Entity/Abonnemment/abonnemment.dart';
import 'package:pickasso/Entity/Association/association.dart';
import 'package:pickasso/Entity/AssociationInfo/associationInfo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:pickasso/Entity/AdressGouv/adresseGouv.dart';
import 'package:pickasso/Entity/Theme/theme.dart';
import 'package:pickasso/Entity/ThemeAssociation/themeAssociation.dart';

part 'description_asso_state.dart';

class DescriptionAssoCubit extends Cubit<DescriptionAssoState> {

  SupabaseClient supabase = Supabase.instance.client;

  DescriptionAssoCubit() : super(DescriptionAssoInitial());

  /// Récupere en base l'association, ses themes, les informations qui lui sont relatives et vérifie si l'étudiant dont l'id est
  /// passer en paramètre est abonné à l'assocition
  ///
  /// * L'id de l'association
  /// * L'id de l'utilisateur connecter à l'application
  void getAssoInfo(int assoId, int userId) async {
    emit(DescriptionAssoLoading());
    print('Mon asso id : '+assoId.toString());
    final resultAsso = await supabase.from("association").select("*").eq("id", assoId);
    List<Association> assos = (resultAsso as List).map((asso) => Association.fromJson(asso)).toList();
    Association myAsso = assos.first;
    final resultAssoInfo = await supabase.from("associationInformation").select("*").filter("assoId", "eq", myAsso.id.toString());
    List<AssociationInfo> assoInfos = (resultAssoInfo as List).map((assoInfo) => AssociationInfo.fromJson(assoInfo)).toList();
    List<int> idToHide = [];
    List<String> suggestion = [];
    final resultAbo = await supabase.from("abonnement").select("*").eq("assoId", assoId).eq("studentId", userId);
    List<Abonnemment> abo = (resultAbo as List).map((abonnement) => Abonnemment.fromJson(abonnement)).toList();
    myAsso.isFollow = abo.isNotEmpty;
    final resultTheme = await supabase.from("theme").select("*");
    List<Themes> themes = (resultTheme as List).map((theme) => Themes.fromJson(theme)).toList();
    final resultThemeAsso = await supabase.from("themeAssociation").select("*").filter("idAsso", "eq", myAsso.id);
    List<ThemeAssociation> themeAsso = (resultThemeAsso as List).map((themeAsso) => ThemeAssociation.fromJson(themeAsso)).toList();
    List<Themes> currentThemes =  _getThemeFromThemeAsso(themes, themeAsso);

    emit(DescriptionAssoLoaded(myAsso, assoInfos, idToHide, suggestion,themes,currentThemes));
  }

  /// Met à jour la liste des informations de l'association à supprimer
  void addIdToRemove(int id) {
    Association newAsso = (this.state as DescriptionAssoLoaded).asso;
    List<AssociationInfo> assoInfo = (this.state as DescriptionAssoLoaded).assoInfos;
    List<int> newList = (this.state as DescriptionAssoLoaded).indexToHide;
    List<String> suggestion = (this.state as DescriptionAssoLoaded).adressSuggetion;
    List<Themes> allThemes = (this.state as DescriptionAssoLoaded).listThemes;
    List<Themes> currentTheme = (this.state as DescriptionAssoLoaded).currentTheme;
    newList.add(id);
    emit(DescriptionAssoLoaded(newAsso, assoInfo, newList, suggestion, allThemes, currentTheme));
  }

  void updateAssoInfo() async {
    final resultAsso = await supabase.from("association").select("*").filter("name", "eq", "Asso Test");
    List<Association> assos = (resultAsso as List).map((asso) => Association.fromJson(asso)).toList();
    Association myAsso = assos.first;
    final resultAssoInfo = await supabase.from("associationInformation").select("*").filter("assoId", "eq", myAsso.id.toString());
    List<AssociationInfo> assoInfos = (resultAssoInfo as List).map((assoInfo) => AssociationInfo.fromJson(assoInfo)).toList();
    List<int> idToHide = (this.state as DescriptionAssoLoaded).indexToHide;
    List<String> suggestion = (this.state as DescriptionAssoLoaded).adressSuggetion;
    List<Themes> allThemes = (this.state as DescriptionAssoLoaded).listThemes;
    List<Themes> currentTheme = (this.state as DescriptionAssoLoaded).currentTheme;

    emit(DescriptionAssoLoaded(myAsso, assoInfos, idToHide, suggestion, allThemes, currentTheme));
  }

  /// Va sonder une API du gouvernement afin de récuperer des suggestion d'adresse
  Future<void> getAdressSuggestion() async {
    List<String> res = [];
    Association newAsso = (this.state as DescriptionAssoLoaded).asso;
    List<AssociationInfo> assoInfo = (this.state as DescriptionAssoLoaded).assoInfos;
    List<int> newList = (this.state as DescriptionAssoLoaded).indexToHide;
    List<Themes> allThemes = (this.state as DescriptionAssoLoaded).listThemes;
    List<Themes> currentTheme = (this.state as DescriptionAssoLoaded).currentTheme;
    try {
      var response = await Dio().get('https://api-adresse.data.gouv.fr/search/?q=8+bd');
      print(response);
      List<AddresseGouv> addresses =
      (response.data['features'] as List).map((address) {
        Map<String, dynamic> res = address['properties'];
        res['x'] = address['geometry']['coordinates'][0];
        res['y'] = address['geometry']['coordinates'][1];
        return AddresseGouv.fromJson(res);
      }).toList();
      for (AddresseGouv info in addresses) {
        print(info.label);
        res.add(info.label);
      }
    } catch (e) {
      print(e);
    }
    emit(DescriptionAssoLoaded(newAsso, assoInfo, newList, res, allThemes, currentTheme));
  }

  //#region CRUD Abonnement

  /// Supprime en base les lignes ligne désignant l'abonnement d'un étudiant à une association *
  ///
  /// * assoId l'id de l'association à laquelle l'étudiant souhaite se desabonner
  /// * userId l'id de l'étudiant souhaitant se desabonner
  void unfollow(int assoId, int userId) async {
    Association? asso;
    if(state is DescriptionAssoLoaded){
      asso = (state as DescriptionAssoLoaded).asso;
      asso.isFollow = false;
      await supabase.from("abonnement").delete().match({"assoId" : assoId}).match({"studentId" : userId});
      emit(DescriptionAssoLoaded(asso, (state as DescriptionAssoLoaded).assoInfos, (state as DescriptionAssoLoaded).indexToHide, (state as DescriptionAssoLoaded).adressSuggetion, (state as DescriptionAssoLoaded).listThemes, (state as DescriptionAssoLoaded).currentTheme));
    }
  }

  /// Ajoute en base une ligne désignant l'abonnement d'un étudiant à une association *
  ///
  /// * assoId l'id de l'association à laquelle l'étudiant souhaite s'abonner
  /// * userId l'id de l'étudiant souhaitant s'abonner
  void follow(int assoId, int userId) async {
    Association? asso;
    if(state is DescriptionAssoLoaded){
      asso = (state as DescriptionAssoLoaded).asso;
      asso.isFollow = true;
      await supabase.from("abonnement").insert({"assoId" : assoId, "studentId" : userId});
      emit(DescriptionAssoLoaded(asso, (state as DescriptionAssoLoaded).assoInfos, (state as DescriptionAssoLoaded).indexToHide, (state as DescriptionAssoLoaded).adressSuggetion,(state as DescriptionAssoLoaded).listThemes, (state as DescriptionAssoLoaded).currentTheme));
    }
  }


  //#endregion

  //#region Private Method

  List<Themes> _getThemeFromThemeAsso(List<Themes> themes , List<ThemeAssociation> themeAsso) {
    List<Themes> res = [];
    for (Themes theme in themes) {
      for (ThemeAssociation jonction in themeAsso) {
        if (theme.id == jonction.idTheme) {
          res.add(theme);
        }
      }
    }
    return res;
  }

  //#endregion

}
