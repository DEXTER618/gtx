import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gtx/lapangcon.dart';

class lat8 extends StatelessWidget {
  lat8({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(lapangcon());

    return Scaffold(
      appBar: AppBar(
        title: Text('Latihan 8'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Sebuah lapangan berbentuk persegi panjang memiliki panjang 15 meter dan lebar 10 meter. Berapa keliling lapangan tersebut?',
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
