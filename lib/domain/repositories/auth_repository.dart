import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRepository {
  Future<String> createWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<String> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<String?> sendLinkForResetPassword({required String email});

  Future<UserCredential?> signInWithGoogle();
}
