import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pickasso/Entity/event.dart';

part 'fil_actualite_state.dart';

class FilActualiteCubit extends Cubit<FilActualiteState> {
  FilActualiteCubit() : super(FilActualiteInitial());

  SupabaseClient supabase = Supabase.instance.client;

  Future<void> getEvents() async{
    emit(FilActualiteLoading());
    final result = await supabase.from("event").select("*");
    List<Event> events =
      (result as List).map((event) => Event.fromJson(event)).toList();
    emit(FilActualiteLoaded(events));
  }
}
