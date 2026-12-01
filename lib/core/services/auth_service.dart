import 'package:local_auth/local_auth.dart';

/// Wraps local authentication and keeps failures user-safe.
class AuthService {
  AuthService({LocalAuthentication? auth})
    : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  Future<bool> isAvailable() async {
    try {
      return await _auth.isDeviceSupported();
    } on Exception {
      return false;
    }
  }

  Future<bool> authenticate(String reason) async {
    try {
      return await _auth.authenticate(
        localizedReason: reason,
        sensitiveTransaction: true,
      );
    } on LocalAuthException {
      return false;
    } on Exception {
      return false;
    }
  }
}
