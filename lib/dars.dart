import 'package:flutter/material.dart';

class Dars extends StatefulWidget {
  const Dars({super.key});

  @override
  State<Dars> createState() => _DarsState();
}

class _DarsState extends State<Dars> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.arrow_back),
              Text("data", style: TextStyle(color: Colors.red)),
              Icon(Icons.add),
              Column(
                children: [
                  Text("alignment"),
                  Row(children: [Icon(Icons.co2, color: Colors.red)]),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
