import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'firestore_service.dart';

class AuthService {
  final FirebaseAuth auth =
      FirebaseAuth.instance;

  final FirestoreService
      firestoreService =
      FirestoreService();

  // ======================
  // REGISTER
  // ======================

  Future<String?> register({
    required String nama,
    required String email,
    required String password,
    required String instagram,
  }) async {
    try {
      UserCredential user =
          await auth
              .createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await user.user!
          .updateDisplayName(nama);

      await firestoreService.saveUser(
        uid: user.user!.uid,
        nama: nama,
        email: email,
        instagram: instagram,
      );

      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }

  // ======================
  // LOGIN
  // ======================

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      await auth
          .signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      SharedPreferences prefs =
          await SharedPreferences
              .getInstance();

      await prefs.setBool(
        "isLogin",
        true,
      );

      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }

  // ======================
  // FORGOT PASSWORD
  // ======================

  Future<String?> forgotPassword(
    String email,
  ) async {
    try {
      await auth.sendPasswordResetEmail(
        email: email,
      );

      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }

  // ======================
  // LOGOUT
  // ======================

  Future<void> logout() async {
    SharedPreferences prefs =
        await SharedPreferences
            .getInstance();

    await prefs.clear();

    await auth.signOut();
  }

  User? getCurrentUser() {
    return auth.currentUser;
  }
}