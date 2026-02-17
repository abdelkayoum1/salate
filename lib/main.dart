import 'package:appquoran/core/utile/service_locator.dart';
import 'package:appquoran/feature/data/home_repo/home_repo_impl.dart';
import 'package:appquoran/feature/presentation/cubit/cubit/card_cubit_cubit.dart';
import 'package:appquoran/feature/presentation/views/quoran.dart';
import 'package:appquoran/feature/presentation/views/views_model/card_model.dart';
import 'package:appquoran/splash_salate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SplashSalate(),
    );
  }
}
