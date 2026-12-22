import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gtx/latihan1.dart';
import 'package:gtx/latihan10.dart';
import 'package:gtx/latihan11.dart';
import 'package:gtx/latihan12.dart';
import 'package:gtx/latihan2.dart';
import 'package:gtx/latihan3.dart';
import 'package:gtx/latihan4.dart';
import 'package:gtx/latihan5.dart';
import 'package:gtx/latihan6.dart';
import 'package:gtx/latihan7.dart';
import 'package:gtx/latihan8.dart';
import 'package:gtx/latihan9.dart';

class menut extends StatelessWidget {
  menut({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Menu Utama'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () => Get.to(() => latihan1()),
              child: Text('Latihan 1 (Counter)'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => Latihan2()),
              child: Text('Latihan 2 (Search)'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => lat3()),
              child: Text('Latihan 3 (Siti)'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => lat4()),
              child: Text('Latihan 4 (Toko)'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => lat5()),
              child: Text('Latihan 5 (Ibu)'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => lat6()),
              child: Text('Latihan 6 (Ali)'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => lat7()),
              child: Text('Latihan 7 (Desa)'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => lat8()),
              child: Text('Latihan 8 (Persegi Panjang)'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => lat9()),
              child: Text('Latihan 9 (Budi)'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => Latihan10()),
              child: Text('Latihan 10 (Pensil)'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => Latihan11()),
              child: Text('Latihan 11 (Pohon)'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => Latihan12()),
              child: Text('Latihan 12 (Beras & Gula)'),
            ),
          ],
        ),
      ),
    );
  }
}
