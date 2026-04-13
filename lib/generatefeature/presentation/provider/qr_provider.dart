import 'package:flutter/material.dart';

class QrProvider extends ChangeNotifier {
  int selectedIndex = 0;
  String text = "";
  String qrdata = "";

void changeIndex(int index) {
  selectedIndex = index;
  text = "";
  qrdata = "";  // یہ بھی reset کریں
  notifyListeners();
}

  void setText(String value) {
    text = value;
    notifyListeners();
  }

  void generateQr(String value) {
    qrdata = value;
    notifyListeners();
  }

  bool get isNotEmpty => qrdata.isNotEmpty;
}