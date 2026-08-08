import 'package:flutter/material.dart';

class SebhaController extends ChangeNotifier {
  int counter = 0;
  int currentZikr = 0;
  double turns = 0;

  final List<String> azkar = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
    "لا إله إلا الله",
    "لا حول ولا قوة إلا بالله",
  ];

  void tasbeeh() {
    counter++;
    turns += 0.03;

    if (counter == 33) {
      counter = 0;
      currentZikr++;

      if (currentZikr >= azkar.length) {
        currentZikr = 0;
      }
    }

    notifyListeners();
  }

  void reset() {
    counter = 0;
    currentZikr = 0;
    turns = 0;
    notifyListeners();
  }
}