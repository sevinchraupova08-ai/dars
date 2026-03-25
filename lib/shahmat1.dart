import 'package:flutter/material.dart';

class Shahmat1 extends StatefulWidget {
  const Shahmat1({super.key});

  @override
  State<Shahmat1> createState() => _Shahmat1State();
}

class _Shahmat1State extends State<Shahmat1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Container(
                    height: 100,
                    width: 100,
                    color: index.isEven ? Colors.red : Colors.white,
                    
                  );
                },
              ),
            ),
            Column(
              children: [
                SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return Container(
                        height: 100,
                        width: 100,
                        color: index.isEven ? Colors.white : Colors.red,
                      );
                    },
                  ),
                ),
                Column(
                  children: [
                    SizedBox(
                      height: 100,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 3,
                        itemBuilder: (context, index) {
                          return Container(
                            height: 100,
                            width: 100,
                            color: index.isEven ? Colors.red : Colors.white,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
