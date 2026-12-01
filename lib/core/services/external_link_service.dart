import 'package:url_launcher/url_launcher.dart';

/// The only outbound link boundary in the app.
///
/// Nothing here runs at startup or in the background. A URL is opened only
/// when the user taps a developer link in Settings > About.
abstract final class ExternalLinkService {
  static Future<bool> open(Uri uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } on Object {
      return false;
    }
  }
}
