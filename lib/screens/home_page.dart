import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_increment_app/controller/getx_controller.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Controller controller = Get.put(Controller());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Getx Increment"),
        backgroundColor: Colors.teal,
      ),
      body: Center(child: Obx(() => 
      Column(
        crossAxisAlignment: .center,
        mainAxisAlignment: .center,
        children: [
          Text("Increment"),
          Text(controller.count.toString())
        ],
      )
      )),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.increment();
        },
        backgroundColor: Colors.teal,
        child: Icon(Icons.add, color: Colors.black, size: 34),
      ),
    );
  }
}
