import 'package:url_launcher/url_launcher.dart';

/// Opens the system dialer for a doctor's phone number.
class PhoneService {
  Future<bool> call(String number) async {
    final Uri uri = Uri(scheme: 'tel', path: number);
    try {
      return await launchUrl(uri);
    } on Exception {
      return false;
    }
  }
}
