import 'package:flutter/material.dart';

class Burchak extends StatelessWidget {
  const Burchak({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment:MainAxisAlignment.spaceBetween ,
            children: [
              Container(height: 120, width: 120, color: Colors.red),
              Container(height: 120, width: 120, color: Colors.red),
            ],
          ),

          Container(height: 120, width: 120, color: Colors.red),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(height: 120, width: 120, color: Colors.red),
              Container(height: 120, width: 120, color: Colors.red),
            ],
          ),
        ],
      ),
    );
  }
}
