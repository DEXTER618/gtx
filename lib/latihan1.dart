import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'counterController.dart';

class latihan1 extends StatelessWidget {
  latihan1({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Countercontroller());
    return Scaffold(
      appBar: AppBar(
        title: Text("Counter"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Obx(() => Text(
              '${controller.count}',
              style: TextStyle(fontSize: 24),
            )),
            SizedBox(height: 16),
            FloatingActionButton(
              onPressed: () {
                controller.increment();
              },
              child: Icon(Icons.add),
            )
          ],
        ),
      ),
    );
  }
}
