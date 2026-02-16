import 'package:flutter/material.dart';

class CardModel extends StatelessWidget {
  const CardModel({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('data')),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          //mainAxisAlignment: MainAxisAlignment.center,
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
                        Text('04:49', style: TextStyle(color: Colors.white)),
                        Text('الفجر', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Text('الفجر', style: TextStyle(color: Colors.black)),
        ],
      ),
    );
  }
}
