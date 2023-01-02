import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'create_event_state.dart';

class CreateEventCubit extends Cubit<CreateEventState> {
  CreateEventCubit() : super(CreateEventRefresh("","",""));

  SupabaseClient supabase = Supabase.instance.client;

  void refresh(String errorMessage, String pathImage) {
    emit(CreateEventRefresh(errorMessage,"",pathImage));
  }

  /// Cette méthode va vérifier toute les informations saisie par l'utilisateur
  /// Il va donc vérifier que les champs obligatoire ont été saisie
  /// Il va vérifier que les prix et nombre de place sont au bon format
  /// Et va publier l'image sur un bucket pour récuperer son url pour le stocké dans la table de l'event
  Future<void> checkData(int assoId, String nomEvent, String datePick, String timePick, String nbPlace, String prix, String description,String image) async {
    if(nomEvent.isEmpty){
      emit(CreateEventRefresh("Erreur : Vous n'avez pas saisie le nom de l'évènement", "",""));
      return;
    }
    if(datePick.isEmpty){
      emit(CreateEventRefresh("Erreur : Vous n'avez pas bien saisie la date","",""));
      return;
    }
    if(description.isEmpty){
      emit(CreateEventRefresh("Erreur : Vous n'avez pas saisie la description", "",""));
      return;
    }
    String datetime = "$datePick $timePick";
    int? nbPlaceInt = int.tryParse(nbPlace);
    if(nbPlaceInt == null && nbPlace.isNotEmpty){
      emit(CreateEventRefresh("Erreur : Vous n'avez pas rentré un nombre correct pour les places","",""));
      return;
    }else if(nbPlace.isEmpty){
      nbPlaceInt=0;
    }
    double? prixInt = double.tryParse(prix);
    if(prixInt == null && prix.isNotEmpty){
      emit(CreateEventRefresh("Erreur : Vous n'avez pas rentré un nombre correct pour le prix","",""));
      return;
    }else if(prix.isEmpty){
      prixInt=0.0;
    }
    String imageSupabase = "";
    if(image.isNotEmpty){
      await supabase.storage.from("imageevent").upload(image, File(image));
      imageSupabase = supabase.storage.from("imageevent").getPublicUrl(image.substring(1));
    }
    await supabase.from("event").insert(
        {'name':nomEvent,
          'description':description,
          'prix':prixInt,
          'nbplace':nbPlaceInt,
          'datetime':datetime,
          'illustrationid':imageSupabase,
          'assoId':assoId,
        });
    emit(CreateEventRefresh("", "L'évènement a bien été créer",""));
  }

}