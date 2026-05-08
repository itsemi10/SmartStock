import 'package:google_sign_in/google_sign_in.dart';

class AuthService {

  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<GoogleSignInAccount?> signInWithGoogle() async {

    try {
      final user = await _googleSignIn.signIn();
      return user;

    } catch (e) {
      return null;
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
  }
}