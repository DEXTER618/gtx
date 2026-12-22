import 'package:flutter/material.dart';
import 'package:get/get.dart';

class pensilcon extends GetxController {
  final tmb1 = TextEditingController();
  final tmb2 = TextEditingController();
  var hasil = 0.obs;
  var sisa = 0.obs;
  void pemabagianSisa() {
    int nilaiTmb1 = int.tryParse(tmb1.text) ?? 0;
    int nilaiTmb2 = int.tryParse(tmb2.text) ?? 1;
    if (nilaiTmb2 == 0) {
      hasil.value = 0;
      sisa.value = 0;
    } else {
      hasil.value = nilaiTmb1 ~/ nilaiTmb2;
      sisa.value = nilaiTmb1 % nilaiTmb2;
    }
  }
}