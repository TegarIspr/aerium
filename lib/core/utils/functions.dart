import 'package:url_launcher/url_launcher.dart';

class Functions {
  static void launchUri(String url) async {
    await launchUrl(Uri.parse(url));
  }
}
