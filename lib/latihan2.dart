import 'package:flutter/material.dart' hide SearchController;
import 'package:get/get.dart';
import 'package:gtx/searchcontroller.dart';

class Latihan2 extends StatelessWidget {
  Latihan2({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SearchController());

    return Scaffold(
      appBar: AppBar(
        title: Text('Latihan 2'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextField(
                controller: controller.textController,
                onChanged: controller.onSearchChanged,
                decoration: InputDecoration(
                  hintText: 'Cari...',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              Obx(() => Text(
                'Mencari: ${controller.searchText.value}',
                style: TextStyle(fontSize: 16),
              )),
            ],
          ),
        ),
      ),
    );
  }
}
