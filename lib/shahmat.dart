import 'package:flutter/material.dart';

class Shahmat extends StatefulWidget {
  const Shahmat({super.key});

  @override
  State<Shahmat> createState() => _ShahmatState();
}

class _ShahmatState extends State<Shahmat> {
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
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Container(
                    height: 100,
                    width: 100,
                    color: index.isEven ? Colors.black : Colors.white,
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
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return Container(
                        height: 100,
                        width: 100,
                        color: index.isEven ? Colors.white : Colors.black,
                      );
                    },
                  ),
                ),
              ],
            ),
            Column(
              children: [
                SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return Container(
                        height: 100,
                        width: 100,
                        color: index.isEven ? Colors.black : Colors.white,
                      );
                    },
                  ),
                ),
              ],
            ),Column(children: [SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Container(
                    height: 100,
                    width: 100,
                    color:index.isEven? Colors.white: Colors.black,
                  
                  );
                
                },
              ),
            ),],)
          ],
        ),
      ),
    );
  }
}








