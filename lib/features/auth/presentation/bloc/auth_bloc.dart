import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/auth_exceptions.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/usecases/sign_in_with_google.dart';

part 'auth_event.dart';
part 'auth_state.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._signInWithGoogle) : super(const AuthInitial()) {
    on<SignInWithGoogleRequested>(_onSignInWithGoogleRequested);
  }

  final SignInWithGoogle _signInWithGoogle;

  Future<void> _onSignInWithGoogleRequested(
    SignInWithGoogleRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      final user = await _signInWithGoogle();
      emit(AuthAuthenticated(user));
    } on SignInCancelledException {
      emit(const AuthError('Sign-in cancelled'));
    } on NoInternetException {
      emit(const AuthError('No internet connection. Please check your network.'));
    } on ServiceUnavailableException {
      emit(const AuthError('Service unavailable. Please try again later.'));
    } catch (_) {
      emit(const AuthError('Sign-in failed. Please try again.'));
    }
  }
}
