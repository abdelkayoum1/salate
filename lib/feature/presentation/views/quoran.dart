import 'package:appquoran/feature/presentation/views/wedjet/quoran_body.dart';
import 'package:flutter/material.dart';

class Quoran extends StatelessWidget {
  const Quoran({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.blueAccent, body: QuoranBody());
  }
}
