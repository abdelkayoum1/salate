import 'package:appquoran/core/utile/tawkit.dart';
import 'package:appquoran/feature/data/models/model_json/model_json.dart';
import 'package:appquoran/feature/presentation/views/wedjet/container_salate.dart';
import 'package:flutter/material.dart';

class Container_Salate_Heur extends StatelessWidget {
  final ModelJson salate;
  const Container_Salate_Heur({super.key, required this.salate});

  @override
  Widget build(BuildContext context) {
    final kayoum = getCurrentPrayer(salate);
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
            container_time_salate(salate: salate),
            SizedBox(height: 20),
            Text(
              kayoum['time'].toString(),
              //:26:16',,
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
