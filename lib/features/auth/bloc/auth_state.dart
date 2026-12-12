import 'package:equatable/equatable.dart';

import '../../../data/models/device_owner.dart';

enum AuthStatus { unknown, unauthenticated, authenticating, authenticated }

class AuthState extends Equatable {
  const AuthState({
    required this.status,
    this.owner,
    this.error,
  });

  const AuthState.unknown() : this(status: AuthStatus.unknown);

  final AuthStatus status;
  final DeviceOwner? owner;
  final String? error;

  AuthState copyWith({
    AuthStatus? status,
    DeviceOwner? owner,
    String? error,
    bool clearError = false,
    bool clearOwner = false,
  }) {
    return AuthState(
      status: status ?? this.status,
      owner: clearOwner ? null : (owner ?? this.owner),
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [status, owner, error];
}
