import 'package:dars/features/home/repository/electronics_repository.dart';
import 'package:flutter/material.dart';
import 'package:dars/features/onboarding/presentation/pages/electronics_model.dart';

class RepositoryProvider extends ChangeNotifier {
  bool isGetting = false;
  String? error;
  List<ElectronicsModel> electronics = [];

  void getElectronics() async {
    error = null;
    electronics.clear();
    isGetting = true;
    notifyListeners();
    try {
      final data = await ElectronicsRepository().getElectronics();
      electronics = data;
    } catch (e) {
      error = e.toString();
    } finally {
      isGetting = false;
      notifyListeners();
    }
  }
}
