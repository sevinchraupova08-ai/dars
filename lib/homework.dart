import 'package:flutter/material.dart';

class Homework extends StatelessWidget {
  const Homework({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 100,
                width: 1000,
                color: Colors.grey,
                margin: EdgeInsets.all(10.0),
                alignment: Alignment.center,
                child: Text("company logo and slogon"),
              ),
            ],
          ),
          Container(
            width: 500,
            height: 125,
            color: Colors.grey,
            margin: EdgeInsets.all(10.0),
            alignment: Alignment.center,
            child: Text("header"),
          ),
          Row(
            children: [
              Container(
                width: 85,
                height: 50,
                color: Colors.grey,
                margin: EdgeInsets.all(20.0),
                alignment: Alignment.center,
                child: Text("navigation"),
              ),
              Container(
                width: 85,
                height: 50,
                color: Colors.grey,
                margin: EdgeInsets.all(20.0),
                alignment: Alignment.center,
              ),
              Container(
                width: 85,
                height: 50,
                color: Colors.grey,
                margin: EdgeInsets.all(20.0),
                alignment: Alignment.center,
              ),
              Container(
                width: 85,
                height: 50,
                color: Colors.grey,
                margin: EdgeInsets.all(20.0),
                alignment: Alignment.center,
              ),
            ],
          ),
          Row(
            children: [
              Container(
                width: 200,
                height: 200,
                color: Colors.grey,
                margin: EdgeInsets.all(20.0),
                alignment: Alignment.center,
                child: Text("about"),
              ),
              Column(
                children: [
                  Container(
                    width: 120,
                    height: 75,
                    color: Colors.grey,
                    alignment: Alignment.center,
                    margin: EdgeInsets.all(10.0),
                    child: Text("quisk links"),
                  ),
                  Container(
                    width: 150,
                    height: 100,
                    color: Colors.grey,
                    alignment: Alignment.center,
                    margin: EdgeInsets.all(10.0),
                    child: Text("quisk links"),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
