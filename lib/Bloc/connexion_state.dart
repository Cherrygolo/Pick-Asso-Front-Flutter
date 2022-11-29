part of 'connexion_cubit.dart';

@immutable
abstract class ConnexionState {}

class ConnexionNotEtablished extends ConnexionState {
  final String globalErrorMsg;
  ConnexionNotEtablished(this.globalErrorMsg);
}

class ConnexionSuccess extends ConnexionState {
  final Student? connectedStudent;
  ConnexionSuccess(this.connectedStudent);
}
