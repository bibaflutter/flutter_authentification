import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  static Future<void>? _googleSignInInitialization;

  Future<void> _initializeGoogleSignIn() {
    return _googleSignInInitialization ??=
        GoogleSignIn.instance.initialize();
  }

  Future<UserCredential> signInWithGoogle() async {
    await _initializeGoogleSignIn();

    // Откроется окно выбора Google-аккаунта.
    final GoogleSignInAccount googleUser =
        await GoogleSignIn.instance.authenticate();

    // Получаем ID-токен Google.
    final String? idToken = googleUser.authentication.idToken;

    if (idToken == null) {
      throw StateError('Google не вернул ID-токен.');
    }

    // Передаём токен Firebase для входа.
    final credential = GoogleAuthProvider.credential(
      idToken: idToken,
    );

    return FirebaseAuth.instance.signInWithCredential(credential);
  }
}