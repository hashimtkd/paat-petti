import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthRemoteDatasource {
  FirebaseAuth auth = FirebaseAuth.instance;

  Future<String> createWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential newUser = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      return "Account successfully created";
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case "email-already-in-use":
          return "Email already exists";

        case "invalid-email":
          return "Invalid email address";

        case "weak-password":
          return "Password is too weak";

        default:
          return e.message ?? "Something went wrong";
      }
    }
  }

  Future<String> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return 'Login successfully';
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          return 'No user found for that email';

        case 'wrong-password':
          return 'Wrong password';

        case 'invalid-email':
          return 'Invalid email address';

        default:
          return e.message ?? 'Something went wrong';
      }
    }
  }

  Future<String?> sendLinkForResetPassword({required String email}) async {
    try {
      await auth.sendPasswordResetEmail(email: email);
      return 'Password reset link has been sent to your email';
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn.instance;

      // Initialize (IMPORTANT in new API)
      await googleSignIn.initialize();

      // Sign in
      final GoogleSignInAccount? googleUser = await googleSignIn.authenticate();

      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );

      print("USER => ${userCredential.user}");

      return userCredential;
    } catch (e) {
      print("Google Sign-In Error: $e");
      return null;
    }
  }
}
