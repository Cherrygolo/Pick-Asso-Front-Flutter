part of 'authentication_cubit.dart';

enum AuthenticationStatus { notEtablished, loading, etablished, error }

extension AuthenticationStatusExtension on AuthenticationStatus {
  bool get isNotEtablished => this == AuthenticationStatus.notEtablished;

  bool get isLoading => this == AuthenticationStatus.loading;

  bool get isEtablished => this == AuthenticationStatus.etablished;
}

class AuthenticationState extends Equatable {
  final AuthenticationStatus status;
  final Student? connectedStudent;
  final String globalErrorMsg;

  const AuthenticationState({
    this.status = AuthenticationStatus.notEtablished,
    this.connectedStudent,
    this.globalErrorMsg = "",
  });

  AuthenticationState copyWith(
      {AuthenticationStatus? status,
      Student? connectedStudent,
      String? globalErrorMsg}) {
    return AuthenticationState(
        status: status ?? this.status,
        connectedStudent: connectedStudent ?? this.connectedStudent,
        globalErrorMsg: globalErrorMsg ?? this.globalErrorMsg);
  }

  @override
  List<Object?> get props => [status, connectedStudent, globalErrorMsg];
}
