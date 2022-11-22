import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pickasso/Entity/student.dart';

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
