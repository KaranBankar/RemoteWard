import 'package:equatable/equatable.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => const [];
}

final class AuthStarted extends AuthEvent {
  const AuthStarted();
}

final class SignInRequested extends AuthEvent {
  const SignInRequested();
}

final class SignOutRequested extends AuthEvent {
  const SignOutRequested();
}
