import 'package:flutter/material.dart' hide SearchController;
import 'package:get/get.dart';

class SearchController extends GetxController {
  final textController = TextEditingController();

  var searchText = ''.obs;

  void onSearchChanged(String v) {
    searchText.value = v;
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
  }
}
