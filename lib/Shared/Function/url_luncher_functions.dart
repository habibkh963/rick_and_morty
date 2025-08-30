import 'package:url_launcher/url_launcher.dart';

void openWhatsApp(String phoneNumber, {String message = ''}) async {
  final url = Uri.parse(
    "https://wa.me/$phoneNumber?text=${Uri.encodeFull(message)}",
  );
  if (await canLaunchUrl(url)) {
    await launchUrl(url, mode: LaunchMode.externalApplication);
  } else {
    throw 'Could not launch WhatsApp';
  }
}

void callPhoneNumber(String phoneNumber) async {
  final url = Uri.parse("tel:$phoneNumber");
  if (await canLaunchUrl(url)) {
    await launchUrl(url, mode: LaunchMode.externalApplication);
  } else {
    throw 'Could not launch phone dialer';
  }
}

void launchUrls(String url) async {
  final uri = Uri.parse("$url");
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    throw 'Could not launch $url dialer';
  }
}
