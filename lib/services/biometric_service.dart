import 'package:local_auth/local_auth.dart';

class BiometricService {

  final LocalAuthentication auth = LocalAuthentication();

  Future<bool> authenticate() async {

    try {

      bool authenticated = await auth.authenticate(
        localizedReason: 'Accede a SmartStock',
      );

      return authenticated;

    } catch (e) {
      return false;
    }
  }
}