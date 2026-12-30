import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class AuthViewModel extends ChangeNotifier {
  AuthViewModel({AuthService? service}) : _service = service ?? AuthService();

  final AuthService _service;
  bool _loading = false;
  String? _error;

  bool get loading => _loading;
  String? get error => _error;

  void _setLoading(bool v) {
    _loading = v;
    notifyListeners();
  }

  void _setError(String? e) {
    _error = e;
    notifyListeners();
  }

  Future<UserCredential?> login(String email, String password) async {
    try {
      _setError(null);
      _setLoading(true);
      final cred = await _service.signInWithEmail(email, password);
      return cred;
    } on FirebaseAuthException catch (e) {
      _setError(_mapCode(e));
      return null;
    } catch (_) {
      _setError('Something went wrong. Please try again.');
      return null;
    } finally {
      _setLoading(false);
    }
  }

  Future<UserCredential?> loginWithGoogle() async {
    try {
      _setError(null);
      _setLoading(true);
      final cred = await _service.signInWithGoogle();
      return cred;
    } on FirebaseAuthException catch (e) {
      _setError(_mapCode(e));
      return null;
    } catch (_) {
      _setError('Something went wrong. Please try again.');
      return null;
    } finally {
      _setLoading(false);
    }
  }

  Future<UserCredential?> register(
    String displayName,
    String email,
    String password,
  ) async {
    try {
      _setError(null);
      _setLoading(true);
      final cred = await _service.registerWithEmail(email, password, displayName);
      return cred;
    } on FirebaseAuthException catch (e) {
      _setError(_mapCode(e));
      return null;
    } catch (_) {
      _setError('Something went wrong. Please try again.');
      return null;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> resetPassword(String email) async {
    try {
      _setError(null);
      _setLoading(true);
      await _service.sendPasswordReset(email);
      return true;
    } on FirebaseAuthException catch (e) {
      _setError(_mapCode(e));
      return false;
    } catch (_) {
      _setError('Something went wrong. Please try again.');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  String _mapCode(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'Invalid email address.';
      case 'user-not-found':
      case 'wrong-password':
        return 'Incorrect email or password.';
      case 'email-already-in-use':
        return 'Email already in use.';
      case 'weak-password':
        return 'Password is too weak.';
      case 'network-request-failed':
        return 'Network error. Check your connection.';
      default:
        return e.message ?? 'Authentication error.';
    }
  }
}
