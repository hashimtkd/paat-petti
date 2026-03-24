abstract class AuthEvent {}

class SignUpEvent extends AuthEvent {
  final String email;
  final String password;

  SignUpEvent({required this.email, required this.password});
}

class SignInEvent extends AuthEvent {
  final String email;
  final String password;

  SignInEvent({required this.email, required this.password});
}

class ResentPasswordEvent extends AuthEvent {
  final String email;

  ResentPasswordEvent({required this.email});
}

class SignInWithGoogleEvent extends AuthEvent {}
