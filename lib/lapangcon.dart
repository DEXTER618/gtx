import 'package:flutter/material.dart';
import 'package:get/get.dart';

class lapangcon extends GetxController {
  final tmb1 = TextEditingController();
  final tmb2 = TextEditingController();
  var hasil = 0.obs;

  void tambah() {
    int nilaiTmb1 = int.tryParse(tmb1.text) ?? 0;
    int nilaiTmb2 = int.tryParse(tmb2.text) ?? 0;


    hasil.value = 2 * (nilaiTmb1 + nilaiTmb2) ;
  }
}