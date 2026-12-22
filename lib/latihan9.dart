import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gtx/budicon.dart';

class lat9 extends StatelessWidget {
  lat9({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(budicon());

    return Scaffold(
      appBar: AppBar(
        title: Text('Latihan 9'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Budi mulai belajar pukul 14.00 dan selesai pukul 15.30. Berapa lama waktu yang digunakan Budi untuk belajar?',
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
                labelText: 'Angka Pertama',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: controller.tmb2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Angka Kedua',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                controller.tambah();
              },
              child: Text('Hitung Hasil'),
            ),
            SizedBox(height: 20),
            Obx(() => Text(
              'Hasil: ${controller.hasil.value}',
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
