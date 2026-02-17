import 'package:appquoran/core/utile/tawkit.dart';
import 'package:appquoran/feature/data/models/model_json/model_json.dart';
import 'package:flutter/material.dart';

class container_time_salate extends StatelessWidget {
  final ModelJson salate;
  container_time_salate({super.key, required this.salate});

  @override
  Widget build(BuildContext context) {
    final kayoum = getCurrentPrayer(salate);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Opacity(
          opacity: 0.5,

          child: Text(
            'salate now ',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        Text(
          //  kayoum['name'].toString(),
          kayoum['name'].toString(),
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
