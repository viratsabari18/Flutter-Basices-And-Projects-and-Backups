import 'package:flutter/material.dart';

class Testscreen extends StatefulWidget {
  const Testscreen({super.key});

  @override
  State<Testscreen> createState() => _TestscreenState();
}

class _TestscreenState extends State<Testscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text("test sceernn ${ModalRoute.of(context)!.settings.arguments as String}")
          ],
        ),
      ),
    );
  }
}