import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pickasso/Entity/student.dart';
import 'package:flutter/cupertino.dart';

part 'connexion_state.dart';

class ConnexionCubit extends Cubit<ConnexionState> {
  ConnexionCubit() : super(ConnexionNotEtablished(""));

  void errorFound(String globalMessage) {
    emit(ConnexionNotEtablished(globalMessage));
  }

  void connexionSucceed(Student connectedStudent) {
    emit(ConnexionSuccess(connectedStudent));
  }
}
