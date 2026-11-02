import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Stream<User?> untuk auth state listener (syarat soal)
  Stream<User?> get authState => _auth.authStateChanges();
  User? get user => _auth.currentUser;

  bool loading = false;
  String? error;

  Future<bool> register(String email, String password) async {
    return _run(() => _auth.createUserWithEmailAndPassword(
        email: email, password: password));
  }

  Future<bool> login(String email, String password) async {
    return _run(() =>
        _auth.signInWithEmailAndPassword(email: email, password: password));
  }

  Future<void> logout() => _auth.signOut();

  Future<bool> _run(Future<void> Function() action) async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      await action();
      loading = false;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      error = e.message;
    } catch (e) {
      error = e.toString();
    }
    loading = false;
    notifyListeners();
    return false;
  }
}