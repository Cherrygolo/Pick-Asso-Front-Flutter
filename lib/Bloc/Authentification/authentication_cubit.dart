import 'package:flutter_bloc/flutter_bloc.dart';
import "package:equatable/equatable.dart";
import 'package:meta/meta.dart';
import 'package:pickasso/Entity/Student/student.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'authentication_state.dart';

class AuthenticationCubit extends Cubit<AuthenticationState> {
  AuthenticationCubit() : super(const AuthenticationState()) {
    checkIfConnected();
  }

  void errorFound(String globalMessage) {
    emit(state.copyWith(
        status: AuthenticationStatus.notEtablished,
        globalErrorMsg: globalMessage));
  }

  void connexionSucceed(Student connectedStudent) {
    emit(state.copyWith(
        status: AuthenticationStatus.etablished,
        connectedStudent: connectedStudent,
        globalErrorMsg: ""));
  }

  void deconnexion() {
    final SupabaseClient supabase = Supabase.instance.client;
    supabase.auth.signOut();
    emit(state.copyWith(
        status: AuthenticationStatus.notEtablished,
        connectedStudent: null,
        globalErrorMsg: ""));
  }

  /// Initialise l'état en fonction de si un utilisateur est déjà connecté ou non
  void checkIfConnected() async {
    emit(state.copyWith(
        status: AuthenticationStatus.loading, globalErrorMsg: ""));

    final SupabaseClient supabase = Supabase.instance.client;

    Session? session = supabase.auth.currentSession;

    if (session == null) {
      emit(state.copyWith(
          status: AuthenticationStatus.notEtablished, globalErrorMsg: ""));
    } else {
      // Récupération des informations de l'utilisateur connectéen base
      String userId = session.user.id;
      final resultStudent =
          await supabase.from("student").select().eq("userId", userId).single();

      Student connectedStudent = Student.fromJson(resultStudent);
      emit(state.copyWith(
          status: AuthenticationStatus.etablished,
          connectedStudent: connectedStudent,
          globalErrorMsg: ""));
    }
  }
}
