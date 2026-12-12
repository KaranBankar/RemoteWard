import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../core/constants/app_constants.dart';
import '../models/device_owner.dart';

class SignInCancelled implements Exception {}

class AuthFailure implements Exception {
  AuthFailure(this.message);
  final String message;
}

class AuthService {
  String? startupError;

  bool get isReady => startupError == null;

  Future<void> prepare() async {
    try {
      await Firebase.initializeApp();
      await GoogleSignIn.instance.initialize();
    } catch (error) {
      startupError =
          'Firebase did not start. Check google-services.json for '
          '${AppConstants.androidApplicationId}. ($error)';
    }
  }

  DeviceOwner? get currentOwner {
    if (!isReady) return null;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return null;
    return _ownerFromUser(user);
  }

  Future<DeviceOwner> signInWithGoogle() async {
    if (!isReady) {
      throw AuthFailure(startupError!);
    }
    if (!GoogleSignIn.instance.supportsAuthenticate()) {
      throw AuthFailure('Google sign-in is not available on this platform.');
    }

    try {
      final account = await GoogleSignIn.instance.authenticate();
      final idToken = account.authentication.idToken;
      if (idToken == null || idToken.isEmpty) {
        throw AuthFailure(
          'Google did not return an ID token. Check Firebase Google sign-in setup.',
        );
      }

      final credential = GoogleAuthProvider.credential(idToken: idToken);
      final result = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );
      final user = result.user;
      if (user == null) {
        throw AuthFailure('Firebase did not return a signed-in owner.');
      }
      return _ownerFromUser(
        user,
        fallbackName: account.displayName,
        fallbackEmail: account.email,
        photoUrl: account.photoUrl,
      );
    } on SignInCancelled {
      rethrow;
    } on AuthFailure {
      rethrow;
    } on GoogleSignInException catch (error) {
      if (error.code == GoogleSignInExceptionCode.canceled) {
        throw SignInCancelled();
      }
      if (error.code == GoogleSignInExceptionCode.clientConfigurationError) {
        throw AuthFailure(
          'Google Sign-In is not configured for ${AppConstants.androidApplicationId}.',
        );
      }
      throw AuthFailure(
        error.description ?? 'Google sign-in failed. Try again.',
      );
    } on FirebaseAuthException catch (error) {
      throw AuthFailure(error.message ?? 'Firebase rejected the sign-in.');
    } catch (_) {
      throw AuthFailure('Sign-in failed. Check the Firebase setup and try again.');
    }
  }

  Future<void> signOut() async {
    try {
      await GoogleSignIn.instance.signOut();
    } catch (_) {}
    if (isReady) {
      await FirebaseAuth.instance.signOut();
    }
  }

  DeviceOwner _ownerFromUser(
    User user, {
    String? fallbackName,
    String? fallbackEmail,
    String? photoUrl,
  }) {
    final name = _firstNonEmpty([user.displayName, fallbackName]) ?? 'Device owner';
    final email = _firstNonEmpty([user.email, fallbackEmail]) ?? '';
    return DeviceOwner(
      uid: user.uid,
      name: name,
      email: email,
      photoUrl: user.photoURL ?? photoUrl,
    );
  }

  String? _firstNonEmpty(List<String?> values) {
    for (final value in values) {
      final trimmed = value?.trim() ?? '';
      if (trimmed.isNotEmpty) return trimmed;
    }
    return null;
  }
}
