import 'package:flutter/material.dart';

class KrsPage extends StatelessWidget {
  const KrsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("KRS Page")),
      body: const Center(
        child: Text("This is KRS Page"),
      ),
    );
  }
}
