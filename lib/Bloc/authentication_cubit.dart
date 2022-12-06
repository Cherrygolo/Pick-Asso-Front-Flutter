import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:pickasso/Entity/student.dart';

part 'authentication_state.dart';

class AuthenticationCubit extends Cubit<AuthenticationState> {
  AuthenticationCubit() : super(const AuthenticationState());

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
}
