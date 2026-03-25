import 'package:flutter/material.dart';

class SHaxmat extends StatelessWidget {
  const SHaxmat({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("shaxmat doskasi 4x4")),
      body: Column(
        children: [
          Row(
            children: [
              Container(color: Colors.red, height: 120, width: 120),
              Container(color: Colors.white, height: 120, width: 120),
              Container(color: Colors.red, height: 120, width: 120),
              Container(color: Colors.white, height: 120, width: 120),
            ],
          ),
          Row(
            children: [
              Container(color: Colors.white, height: 120, width: 120),
              Container(color: Colors.red, height: 120, width: 120),
              Container(color: Colors.white, height: 120, width: 120),
              Container(color: Colors.red, height: 120, width: 120),
            ],
          ),
          Row(
            children: [
              Container(color: Colors.red, height: 120, width: 120),
              Container(color: Colors.white, height: 120, width: 120),
              Container(color: Colors.red, height: 120, width: 120),
              Container(color: Colors.white, height: 120, width: 120),
            ],
          ), Row(
            children: [
              Container(color: Colors.white, height: 120, width: 120),
              Container(color: Colors.red, height: 120, width: 120),
              Container(color: Colors.white, height: 120, width: 120),
              Container(color: Colors.red, height: 120, width: 120),
            ],
          ),
        ],
      ),
    );
  }
}
