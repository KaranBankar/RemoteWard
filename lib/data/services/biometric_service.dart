import 'package:local_auth/local_auth.dart';

class BiometricException implements Exception {
  BiometricException(this.message);
  final String message;
}

class BiometricService {
  BiometricService({LocalAuthentication? auth}) : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  Future<void> confirmOwner() async {
    final supported = await _auth.isDeviceSupported();
    if (!supported) {
      throw BiometricException(
        'This device has no screen lock. Set a fingerprint, face, PIN, or password, then export again.',
      );
    }

    try {
      final ok = await _auth.authenticate(
        localizedReason: 'Confirm you are the device owner to export feedback.',
        biometricOnly: false,
        persistAcrossBackgrounding: true,
      );
      if (!ok) {
        throw BiometricException('Export needs the device owner to authenticate.');
      }
    } on LocalAuthException catch (error) {
      throw BiometricException(_message(error));
    }
  }

  String _message(LocalAuthException error) {
    switch (error.code) {
      case LocalAuthExceptionCode.userCanceled:
      case LocalAuthExceptionCode.systemCanceled:
      case LocalAuthExceptionCode.timeout:
        return 'Export cancelled.';
      case LocalAuthExceptionCode.noCredentialsSet:
      case LocalAuthExceptionCode.noBiometricsEnrolled:
        return 'Set a fingerprint, face, or device passcode, then export again.';
      default:
        return error.description ?? 'Could not authenticate the device owner.';
    }
  }
}
