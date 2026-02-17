import 'package:appquoran/core/utile/service_locator.dart';
import 'package:appquoran/feature/data/home_repo/home_repo_impl.dart';
import 'package:appquoran/feature/presentation/cubit/cubit/card_cubit_cubit.dart';
import 'package:appquoran/feature/presentation/views/wedjet/quoran_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Quoran extends StatefulWidget {
  const Quoran({super.key});

  @override
  State<Quoran> createState() => _QuoranState();
}

class _QuoranState extends State<Quoran> {
  @override
  /*
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<CardCubitCubit>().get();
  }
*/
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body: BlocProvider(
        create: (context) {
          final cubit = CardCubitCubit(getit.get<HomeRepoImpl>());
          print('succes');
          cubit.get();
          return cubit;
        },
        child: QuoranBody(),
      ),
    );
  }
}
