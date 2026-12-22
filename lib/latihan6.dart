import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gtx/alicon.dart';

class lat6 extends StatelessWidget {
  lat6({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(alicon());

    return Scaffold(
      appBar: AppBar(
        title: Text('Latihan 6'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Ali memiliki seutas tali sepanjang 150 cm. Ia memotong tali tersebut menjadi 3 bagian yang sama panjang. Berapa panjang masing-masing bagian?',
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
