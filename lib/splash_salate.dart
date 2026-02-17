import 'package:appquoran/feature/presentation/views/quoran.dart';
import 'package:flutter/material.dart';

class SplashSalate extends StatefulWidget {
  const SplashSalate({super.key});

  @override
  State<SplashSalate> createState() => _SalateState();
}

class _SalateState extends State<SplashSalate> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Quoran()),
      );
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        // backgroundColor: const Color.fromARGB(255, 100, 150, 191),
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset('assets/flt5.png'),
              ),
              Expanded(child: SizedBox(height: 30)),

              Text(
                'نور  الصلاة',

                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 40,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
