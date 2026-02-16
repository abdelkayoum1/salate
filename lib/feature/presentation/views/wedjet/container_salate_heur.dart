import 'package:appquoran/feature/presentation/views/wedjet/container_salate.dart';
import 'package:flutter/material.dart';

class Container_Salate_Heur extends StatelessWidget {
  const Container_Salate_Heur({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      width: 250,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 8, 57, 97),
        borderRadius: BorderRadius.circular(12),
      ),

      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0),
        child: Column(
          children: [
            container_time_salate(),
            SizedBox(height: 20),
            Text(
              '02:26:16',
              style: TextStyle(
                color: Colors.yellow,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
