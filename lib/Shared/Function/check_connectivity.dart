import 'package:connectivity_plus/connectivity_plus.dart';

Future<bool> checkConnectivityStatus() async {
  final List<ConnectivityResult> connectivityResult =
      await (Connectivity().checkConnectivity());

  // This condition is for demo purposes only to explain every connection type.
  // Use conditions which work for your requirements.
  if (connectivityResult.contains(ConnectivityResult.mobile)) {
    return true;
  } else if (connectivityResult.contains(ConnectivityResult.wifi)) {
    return true;
  } else if (connectivityResult.contains(ConnectivityResult.vpn)) {
    return true;
  } else if (connectivityResult.contains(ConnectivityResult.other)) {
    return true;
  } else if (connectivityResult.contains(ConnectivityResult.none)) {
    return false;
  } else {
    return false;
  }
}
