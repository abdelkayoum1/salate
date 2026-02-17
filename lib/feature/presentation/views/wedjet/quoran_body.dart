import 'package:appquoran/feature/data/models/model_json/model_json.dart';
import 'package:appquoran/feature/presentation/cubit/cubit/card_cubit_cubit.dart';
import 'package:appquoran/feature/presentation/views/wedjet/container_salate_heur.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuoranBody extends StatefulWidget {
  const QuoranBody({super.key});

  @override
  State<QuoranBody> createState() => _QuoranBodyState();
}

class _QuoranBodyState extends State<QuoranBody> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: BlocConsumer<CardCubitCubit, CardCubitState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is CardCubitsucces) {
            return Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 18, 77, 125).withValues(),
                  ),
                ],

                // color: const Color.fromARGB(255, 45, 141, 219),
                borderRadius: BorderRadius.circular(12),
              ),
              width: MediaQuery.of(context).size.height * .5,
              height: MediaQuery.of(context).size.height * .9,

              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Column(
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      child: Text(
                        'تعطيل التنبيه',
                        style: TextStyle(color: Colors.white),
                      ),
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(
                          Colors.green,
                        ),
                      ),
                    ),
                    Opacity(
                      opacity: 0.6,
                      child: Text(
                        '(يجب تفعيله  ليعمل الادان تلقائيا)',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Beirut',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Opacity(
                      opacity: 0.8,
                      child: Text(
                        '${state.salate.data?.date?.hijri?.month?.ar} ${state.salate.data?.date?.hijri?.weekday?.en ?? '2'} ${state.salate.data?.date?.gregorian?.date}',

                        //| 28 16',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container_Salate_Heur(salate: state.salate),
                    Card_modelee(salate: state.salate),
                  ],
                ),
              ),
            );
          } else {
            return CircularProgressIndicator();
          }
        },
      ),
    );
  }
}

class Card_modelee extends StatelessWidget {
  final ModelJson salate;
  const Card_modelee({super.key, required this.salate});

  @override
  Widget build(BuildContext context) {
    final times = [
      salate.data!.times!.fajr,
      salate.data!.times!.sunrise,
      salate.data!.times!.dhuhr,
      salate.data!.times!.asr,
      salate.data!.times!.maghrib,
      salate.data!.times!.isha,
    ];
    final names = ["Fajr", "Sunrise", "Dhuhr", "Asr", "Maghrib", "Isha"];
    return Expanded(
      child: ListView.builder(
        itemCount: times.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10),

            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 34, 98, 150),
                borderRadius: BorderRadius.circular(12),
              ),
              width: double.infinity,
              height: 50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(times[index]!, style: TextStyle(color: Colors.white)),
                  Text(names[index], style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
