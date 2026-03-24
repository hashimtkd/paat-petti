import 'package:firebase_auth/firebase_auth.dart';
import 'package:paat_petti/data/datasource/remote/auth_remote_datasource.dart';
import 'package:paat_petti/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource remoteDatasource;

  AuthRepositoryImpl(this.remoteDatasource);

  @override
  Future<String> createWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return await remoteDatasource.createWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<String?> sendLinkForResetPassword({required String email}) async {
    return await remoteDatasource.sendLinkForResetPassword(email: email);
  }

  @override
  Future<String> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return await remoteDatasource.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<UserCredential?> signInWithGoogle() async {
    return await remoteDatasource.signInWithGoogle();
  }
}
