import 'package:flutter/material.dart';
import 'package:scannerapp/scanfeature/presentation/pages/modelscan.dart';
import 'package:scannerapp/scanfeature/presentation/pages/scanstorage.dart';

class Scanprovider extends ChangeNotifier {
  List<Modelscan> _scanHistory = [];

  List<Modelscan> get scanHistory => _scanHistory;

  Future<void> loadScans() async {
    final data = await ScanStorage.loadScans();
    _scanHistory = data;
    notifyListeners();
  }

  Future<void> clearScans() async {
    _scanHistory.clear();
    await ScanStorage.saveScans(_scanHistory);
    notifyListeners();
  }
    Future<void> addScan(String result) async {
    scanHistory.add(Modelscan(result: result));
    await ScanStorage.saveScans(scanHistory);
    notifyListeners();
  }
}
