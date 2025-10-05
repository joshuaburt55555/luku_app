import 'package:flutter/material.dart';

class Testpg extends StatelessWidget {
  const Testpg({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Success'),
      ),
      body: const Icon(
        Icons.check,
        size: 200,
        color: Colors.blue,
      ),
    );
  }
}
