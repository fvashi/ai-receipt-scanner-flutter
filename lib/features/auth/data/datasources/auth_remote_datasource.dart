import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/auth_exceptions.dart';
import '../models/auth_user_model.dart';

abstract interface class AuthRemoteDataSource {
  Stream<AuthUserModel?> get authStateChanges;
  Future<AuthUserModel> signInWithGoogle();
  Future<void> signOut();
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._firebaseAuth, this._googleSignIn);

  final fb.FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;

  @override
  Stream<AuthUserModel?> get authStateChanges => _firebaseAuth
      .authStateChanges()
      .map((user) => user == null ? null : AuthUserModel.fromFirebaseUser(user));

  @override
  Future<AuthUserModel> signInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        throw const SignInCancelledException();
      }

      final googleAuth = await googleUser.authentication;
      final credential = fb.GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _firebaseAuth.signInWithCredential(credential);
      final user = userCredential.user;
      if (user == null) {
        throw const SignInFailedException();
      }
      return AuthUserModel.fromFirebaseUser(user);
    } on AuthException {
      rethrow;
    } on SocketException {
      throw const NoInternetException();
    } on fb.FirebaseAuthException catch (e) {
      throw switch (e.code) {
        'network-request-failed' => const NoInternetException(),
        'internal-error' ||
        'operation-not-allowed' ||
        'unauthorized-domain' ||
        'api-key-not-valid' =>
          const ServiceUnavailableException(),
        _ => const SignInFailedException(),
      };
    } on PlatformException catch (e) {
      switch (e.code) {
        case GoogleSignIn.kSignInCanceledError:
          throw const SignInCancelledException();
        case GoogleSignIn.kNetworkError:
          throw const NoInternetException();
        default:
          throw const SignInFailedException();
      }
    } catch (_) {
      throw const SignInFailedException();
    }
  }

  @override
  Future<void> signOut() async {
    await Future.wait([_firebaseAuth.signOut(), _googleSignIn.signOut()]);
  }
}
