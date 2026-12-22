import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gtx/siticon.dart';

class lat3 extends StatelessWidget {
  lat3({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Siticon());

    return Scaffold(
      appBar: AppBar(
        title: Text('Latihan 3'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Siti memiliki 45 kelereng. Dia memberikan 12 kelereng kepada adiknya. Setelah itu, dia mendapatkan 18 kelereng lagi dari temannya. Berapa jumlah kelereng Siti sekarang?',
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
