import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Lastcon extends GetxController {
  final tmb1 = TextEditingController();
  final tmb2 = TextEditingController();
  final tmb3 = TextEditingController();
  final tmb4 = TextEditingController();
  var hasil = 0.obs;

  void hitungTotal() {
    int nilaiTmb1 = int.tryParse(tmb1.text) ?? 0;
    int nilaiTmb2 = int.tryParse(tmb2.text) ?? 0;
    int nilaiTmb3 = int.tryParse(tmb3.text) ?? 0;
    int nilaiTmb4 = int.tryParse(tmb4.text) ?? 0;

    hasil.value = (nilaiTmb1 * nilaiTmb2) + (nilaiTmb3 * nilaiTmb4);
  }

  void pemabagianSisa() {
    hitungTotal();
  }
}

typedef lastcon = Lastcon;
