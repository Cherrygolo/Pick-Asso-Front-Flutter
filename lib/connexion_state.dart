part of 'connexion_cubit.dart';

@immutable
abstract class ConnexionState {}

class ConnexionNotEtablished extends ConnexionState {
  String globalErrorMsg;
  ConnexionNotEtablished(this.globalErrorMsg);
}

class ConnexionSuccess extends ConnexionState {
  Student? connectedStudent;
  ConnexionSuccess(this.connectedStudent);
}
