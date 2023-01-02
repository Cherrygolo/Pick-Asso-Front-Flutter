import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Entity/Association/association.dart';
import 'package:pickasso/Entity/Event/event.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'list_evenement_state.dart';

class ListEvenementCubit extends Cubit<ListEvenementState> {
  ListEvenementCubit() : super(ListEvenementInitial());

  SupabaseClient supabase = Supabase.instance.client;

  /// Cette méthode va récupérer tout les evenements des associations suivie par l'étudiant connectée
  Future<void> getEvents(int assoId) async {
    emit(ListEvenementLoading());

    // Récuperation de toute les associations
    var result = await supabase.from("association").select("*").eq("id", assoId);
    List<Association> listAllAssociation = (result as List)
        .map((association) => Association.fromJson(association))
        .toList();

    // On recupere les event des asso suivie
    result = await supabase.from("event").select("*").eq("assoId", assoId);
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

    emit(ListEvenementLoaded(goodEvent,assoId));
  }

  Future<void> refresh () async {
    if (state is ListEvenementLoaded) {
      getEvents((state as ListEvenementLoaded).assoId);
    }
  }

  /// Cette méthode permet de transformer une string non parsable en string parsable par Datetime
  String transformToParsableDatetime(String datetime){
    // datetime = DD/MM/yyyy HH:mm
    // datetime parsable = yyyy-MM-DD HH:mm:ss
    return "${datetime.substring(6,10)}-${datetime.substring(3,5)}-${datetime.substring(0,2)} ${datetime.substring(11)}:00";
  }


}
