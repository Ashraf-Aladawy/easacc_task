import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

class AuthService extends ChangeNotifier {
  GoogleSignInAccount? googleUser;
  AccessToken? fbAccessToken;

  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  AuthService({String? clientId, String? serverClientId}) {
    _initializeGoogleSignIn(clientId, "976787121446-of188kdibm65mathn07gfdg0mbfvgao7.apps.googleusercontent.com");
  }

  Future<void> _initializeGoogleSignIn(String? clientId, String? serverClientId) async {
    try {
      await _googleSignIn.initialize(clientId: clientId, serverClientId: serverClientId);
      googleUser = await _googleSignIn.attemptLightweightAuthentication();
      notifyListeners();
    } catch (e) {
      debugPrint('Google initialization error: $e');
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      googleUser = await _googleSignIn.authenticate();
      notifyListeners();
    } catch (e) {
      debugPrint('Google sign-in error: $e');
    }
  }

  Future<void> signOutGoogle() async {
    try {
      await _googleSignIn.signOut();
      googleUser = null;
      notifyListeners();
    } catch (e) {
      debugPrint('Google sign-out error: $e');
    }
  }

  Future<void> signInWithFacebook() async {
    try {
      final LoginResult result = await FacebookAuth.instance.login();
      if (result.status == LoginStatus.success) {
        fbAccessToken = result.accessToken;
        notifyListeners();
      } else {
        debugPrint('Facebook login failed: ${result.status}');
      }
    } catch (e) {
      debugPrint('Facebook login error: $e');
    }
  }

  Future<void> signOutFacebook() async {
    try {
      await FacebookAuth.instance.logOut();
      fbAccessToken = null;
      notifyListeners();
    } catch (e) {
      debugPrint('Facebook logout error: $e');
    }
  }
}
