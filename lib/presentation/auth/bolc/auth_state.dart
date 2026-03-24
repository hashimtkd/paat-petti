abstract class AuthState {}

class AuthStateInitial extends AuthState {}

class AuthStateLoading extends AuthState {}

class AuthStateSuccess extends AuthState {
  final String? successMessage;

  AuthStateSuccess({this.successMessage});
}

class AuthStateError extends AuthState {
  final String error;

  AuthStateError({required this.error});
}
