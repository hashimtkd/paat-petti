import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:paat_petti/data/repositories/auth_repository_impl.dart';

import 'package:paat_petti/presentation/auth/bolc/auth_event.dart';
import 'package:paat_petti/presentation/auth/bolc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepositoryImpl repository;

  AuthBloc({required this.repository}) : super(AuthStateInitial()) {
    on<SignUpEvent>((event, emit) async {
      emit(AuthStateLoading());

      final result = await repository.createWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );
      log(result);
      if (result == "Account successfully created") {
        emit(AuthStateSuccess(successMessage: result));
      } else {
        emit(AuthStateError(error: result));
      }
    });

    on<SignInEvent>((event, emit) async {
      emit(AuthStateLoading());

      final result = await repository.signInWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );

      if (result == 'Login successfully') {
        emit(AuthStateSuccess(successMessage: result));
      } else {
        emit(AuthStateError(error: result));
      }
    });

    on<ResentPasswordEvent>((event, emit) async {
      emit(AuthStateLoading());

      final result = await repository.sendLinkForResetPassword(
        email: event.email,
      );

      if (result == 'Password reset link has been sent to your email') {
        emit(AuthStateSuccess(successMessage: result!));
      } else {
        emit(AuthStateError(error: result!));
      }
    });

    on<SignInWithGoogleEvent>((event, emit) async {
      emit(AuthStateLoading());
      await repository.signInWithGoogle();
      emit(AuthStateSuccess());
    });
  }
}
