import 'package:flutter/foundation.dart';

class KlienState extends ChangeNotifier {
  final List<String> klien = [];
  void tambah(String nama) {
    klien.add(nama);
    klien.sort();
    notifyListeners();
  }

  void hapus(int index) {
    klien.removeAt(index);
    notifyListeners();
  }
}
final klienState = KlienState();
