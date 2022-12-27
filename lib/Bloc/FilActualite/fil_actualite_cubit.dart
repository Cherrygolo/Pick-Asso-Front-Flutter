import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pickasso/Entity/Abonnemment/abonnemment.dart';
import 'package:pickasso/Entity/Association/association.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pickasso/Entity/Event/event.dart';

part 'fil_actualite_state.dart';

class FilActualiteCubit extends Cubit<FilActualiteState> {
  FilActualiteCubit() : super(FilActualiteInitial());

  SupabaseClient supabase = Supabase.instance.client;

  /// Cette méthode va récupérer tout les evenements des associations suivie par l'étudiant connectée
  Future<void> getEvents(int studentId) async {
    emit(FilActualiteLoading());

    // Recuperation de toutes les idAsso suivie
    var result = await supabase.from("abonnement").select("*").eq("studentId", studentId);
    List<Abonnemment> listAbonnemment = (result as List)
        .map((abonnemment) => Abonnemment.fromJson(abonnemment))
        .toList();

    // On stock les id des asso suivie dans une liste
    List<int> assoIds = List.empty(growable: true);
    for (Abonnemment abonnemment in listAbonnemment) {
      assoIds.add(abonnemment.assoId);
    }

    // Récuperation de toute les associations
    result = await supabase.from("association").select("*").in_("id", assoIds);
    List<Association> listAllAssociation = (result as List)
        .map((association) => Association.fromJson(association))
        .toList();

    // On recupere les event des asso suivie
    result = await supabase.from("event").select("*").in_("assoId", assoIds);
    List<Event> events =
        (result as List).map((event) => Event.fromJson(event)).toList();

    List<Event> goodEvent = [];
    // On ajoute les informations necessaire a chaque event
    for (Event e in events) {
      String parsableDatetime = transformToParsableDatetime(e.datetime);
      e.dateTimeParse = DateTime.parse(parsableDatetime);
      for (Association a in listAllAssociation) {
        if (e.assoId == a.id) {
          e.assoAvatarId = a.avatarId;
          e.assoName = a.name;
        }
      }
      if(e.dateTimeParse!.isAfter(DateTime.now())){
        goodEvent.add(e);
      }
    }

    goodEvent.sort((e1,e2) => e1.dateTimeParse!.compareTo(e2.dateTimeParse!));

    emit(FilActualiteLoaded(goodEvent, studentId));
  }

  Future<void> refresh() async {
    if (state is FilActualiteLoaded) {
      getEvents((state as FilActualiteLoaded).studentId);
    }
  }

  /// Cette méthode permet de transformer une string non parsable en string parsable par Datetime
  String transformToParsableDatetime(String datetime){
    // datetime = DD/MM/yyyy HH:mm
    // datetime parsable = yyyy-MM-DD HH:mm:ss
    return "${datetime.substring(6,10)}-${datetime.substring(3,5)}-${datetime.substring(0,2)} ${datetime.substring(11)}:00";
  }
}
