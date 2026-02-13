import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';
import 'package:state_management/state_management_examples.dart';

class Name extends StatelessWidget {
  const Name({super.key});

  @override
  Widget build(BuildContext context) {
    final myconc = Get.put(StateManagementExamples());
    return Scaffold(
      body: Center(
        child: Column(
          children: [
               Obx(
              () => Text(
                "Count value is ${myconc.count.value}}",
                style: const TextStyle(fontSize: 22),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("go back"),
            ),
          ],
        ),
      ),
    );
  }
}
