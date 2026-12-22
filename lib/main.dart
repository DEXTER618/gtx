import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gtx/menu.dart';

void main() {
  runApp(myApp());
}

class myApp extends StatelessWidget {
  myApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: menut(),
    );
  }
}
