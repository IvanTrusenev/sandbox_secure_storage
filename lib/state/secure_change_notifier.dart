import 'package:flutter/foundation.dart';

class SecureChangeNotifier with ChangeNotifier {
  SecureChangeNotifier() {
    _secret = '';
  }

  late String _secret;

  set secret(String secret) {
    _secret = secret;
    notifyListeners();
  }

  String get secret => _secret;
}
