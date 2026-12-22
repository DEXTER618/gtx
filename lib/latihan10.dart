import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gtx/pensilcon.dart';

class Latihan10 extends StatelessWidget {
  Latihan10({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(pensilcon());

    return Scaffold(
      appBar: AppBar(
        title: Text('Latihan 10'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Sebuah kotak berisi 25 pensil. Pensil-pensil tersebut akan dibagikan kepada 6 anak secara merata. Berapa pensil yang diterima setiap anak dan berapa sisa pensil yang tidak terbagi?',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: controller.tmb1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Jumlah Pensil',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: controller.tmb2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Jumlah Anak',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                controller.pemabagianSisa();
              },
              child: Text('Hitung Hasil'),
            ),
            SizedBox(height: 20),
            Obx(() => Text(
              'Hasil: ${controller.hasil.value}\nSisa: ${controller.sisa.value}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            )),
          ],
        ),
      ),
    );
  }
}
