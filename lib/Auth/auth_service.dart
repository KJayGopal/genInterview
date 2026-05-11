import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  Future signIn(String email, String password) async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }
}
