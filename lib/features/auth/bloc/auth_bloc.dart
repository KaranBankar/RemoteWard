import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/services/auth_service.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._auth) : super(const AuthState.unknown()) {
    on<AuthStarted>(_onStarted);
    on<SignInRequested>(_onSignIn);
    on<SignOutRequested>(_onSignOut);
  }

  final AuthService _auth;

  Future<void> _onStarted(AuthStarted event, Emitter<AuthState> emit) async {
    if (_auth.startupError != null) {
      emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          error: _auth.startupError,
        ),
      );
      return;
    }
    final owner = _auth.currentOwner;
    if (owner == null) {
      emit(const AuthState(status: AuthStatus.unauthenticated));
    } else {
      emit(AuthState(status: AuthStatus.authenticated, owner: owner));
    }
  }

  Future<void> _onSignIn(SignInRequested event, Emitter<AuthState> emit) async {
    if (state.status == AuthStatus.authenticating) return;
    emit(
      state.copyWith(
        status: AuthStatus.authenticating,
        clearError: true,
        clearOwner: true,
      ),
    );
    try {
      final owner = await _auth.signInWithGoogle();
      if (isClosed) return;
      emit(AuthState(status: AuthStatus.authenticated, owner: owner));
    } on SignInCancelled {
      emit(const AuthState(status: AuthStatus.unauthenticated));
    } on AuthFailure catch (error) {
      emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          error: error.message,
        ),
      );
    }
  }

  Future<void> _onSignOut(SignOutRequested event, Emitter<AuthState> emit) async {
    await _auth.signOut();
    if (isClosed) return;
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }
}
