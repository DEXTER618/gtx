import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gtx/lastcon.dart';

class Latihan12 extends StatelessWidget {
  Latihan12({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Lastcon());

    return Scaffold(
      appBar: AppBar(
        title: Text('Latihan 12'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Ibu membeli 15 kg beras seharga Rp12.500 per kg dan 8 kg gula seharga Rp14.000 per kg. Berapa total belanja ibu?',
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
            SizedBox(height: 16),
            TextField(
              controller: controller.tmb3,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Angka Ketiga',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: controller.tmb4,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Angka Keempat',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                controller.hitungTotal();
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
