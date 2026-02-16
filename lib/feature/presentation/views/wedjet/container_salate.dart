import 'package:flutter/material.dart';

class container_time_salate extends StatelessWidget {
  const container_time_salate({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Opacity(
          opacity: 0.5,

          child: Text(
            ' :الصلاة القادمة',
            style: TextStyle(color: Colors.white),
          ),
        ),
        Text(
          'الظهر',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
