import 'package:firebase_auth/firebase_auth.dart' as fb;
import '../../domain/entities/auth_user.dart';

class AuthUserModel extends AuthUser {
  const AuthUserModel({
    required super.uid,
    required super.email,
    super.displayName,
    super.photoUrl,
  });

  factory AuthUserModel.fromFirebaseUser(fb.User user) => AuthUserModel(
        uid: user.uid,
        email: user.email,
        displayName: user.displayName,
        photoUrl: user.photoURL,
      );
}
