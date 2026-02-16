import 'package:appquoran/feature/presentation/views/wedjet/container_salate_heur.dart';

import 'package:flutter/material.dart';

class QuoranBody extends StatelessWidget {
  const QuoranBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.black.withValues())],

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
                  backgroundColor: MaterialStateProperty.all(Colors.green),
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
                  'شعبان Feb 2026 | 28 16',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              SizedBox(height: 10),
              Container_Salate_Heur(),
              Expanded(
                child: ListView.builder(
                  itemCount: 3,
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
                            Text(
                              '04:49',
                              style: TextStyle(color: Colors.white),
                            ),
                            Text(
                              'الفجر',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
