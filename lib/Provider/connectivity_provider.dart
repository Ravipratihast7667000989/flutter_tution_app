import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../Services/connectivity_service/connectivity_service.dart';

class NetworkViewModel extends ChangeNotifier {
  bool _isConnected = false;
  bool get isConnected => _isConnected;

  NetworkViewModel() {
    _listenNetwork();
  }

  void _listenNetwork() {
    Connectivity().onConnectivityChanged.listen((_) async {
      await checkInternet();
    });
  }

  Future<void> checkInternet() async {
    final result = await InternetService.hasInternet();
    if (_isConnected != result) {
      _isConnected = result;
      notifyListeners();
    }
  }
}
