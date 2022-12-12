import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pickasso/Entity/abonnemment.dart';
import 'package:pickasso/Entity/association.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pickasso/Entity/event.dart';

part 'fil_actualite_state.dart';

class FilActualiteCubit extends Cubit<FilActualiteState> {
  FilActualiteCubit() : super(FilActualiteInitial());

  SupabaseClient supabase = Supabase.instance.client;

  Future<void> getEvents(int studentId) async {
    emit(FilActualiteLoading());

    // Récuperation de toute les associations
    var result = await supabase.from("association").select("*");
    List<Association> listAllAssociation = (result as List)
        .map((association) => Association.fromJson(association))
        .toList();

    List<Association> listAssociation = List.empty(growable: true);

    // Recuperation de toutes les idAsso suivie
    result = await supabase.from("abonnement").select("*").eq("studentId", studentId);
    List<Abonnemment> listAbonnemment = (result as List)
        .map((abonnemment) => Abonnemment.fromJson(abonnemment))
        .toList();

    // On stock les id des asso suivie dans une liste
    List<int> assoIds = List.empty(growable: true);
    for (Abonnemment abonnemment in listAbonnemment) {
      assoIds.add(abonnemment.assoId);
    }

    // On filtre la liste de toute les asso
    for (Association association in listAllAssociation) {
      if (assoIds.contains(association.id)) {
        association.isFollow = true;
        listAssociation.add(association);
      }
    }

    // On recupere les event des asso suivie
    result = await supabase.from("event").select("*").in_("assoId", assoIds);
    List<Event> events =
        (result as List).map((event) => Event.fromJson(event)).toList();

    // On ajoute les informations necessaire a chaque event
    for (Event e in events) {
      for (Association a in listAssociation) {
        if (e.assoId == a.id) {
          e.assoAvatarId = a.avatarId;
          e.assoName = a.name;
        }
      }
    }

    emit(FilActualiteLoaded(events, studentId));
  }

  Future<void> refresh() async {
    if (state is FilActualiteLoaded) {
      getEvents((state as FilActualiteLoaded).studentId);
    }
  }
}
