import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gtx/pohoncon.dart';

class Latihan11 extends StatelessWidget {
  Latihan11({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(pohoncon());

    return Scaffold(
      appBar: AppBar(
        title: Text('Latihan 11'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Di kebun ada 4.536 pohon mangga, 3.248 pohon rambutan, dan 2.876 pohon durian. Berapa jumlah pohon di kebun?',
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
