import 'package:flutter/material.dart';
import 'api_service.dart';

class ApiProvider with ChangeNotifier {
  ApiService? _apiService;

  ApiService? get apiService => _apiService;

  void setApiService(ApiService service) {
    _apiService = service;
    notifyListeners();
  }
}
