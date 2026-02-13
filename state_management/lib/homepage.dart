import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'state_management_examples.dart';
import 'secondscreen.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final myconc = Get.put(StateManagementExamples());
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(
              () => Text(
                "Count value is ${myconc.count.value}}",
                style: const TextStyle(fontSize: 22),
              ),
            ),

            ElevatedButton(
              onPressed: () {
                myconc.inc();
              },
              child: const Text("Increment"),
            ),

            ElevatedButton(
              onPressed: () {
                myconc.dec();
              },
              child: const Text("Decrement"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Name()),
                );
              },
              child: const Text("Next Screen"),
            ),
          ],
        ),
      ),
    );
  }
}
