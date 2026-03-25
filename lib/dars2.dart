import 'package:flutter/material.dart';

class Dars2 extends StatelessWidget {
  const Dars2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [InkWell(onTap: (){
            print("object");
          },),
            SizedBox(
              height: 50.0,
              width: 200,
              child: ElevatedButton(
                onPressed: () {
                  print("hello");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: 15.0,
                    vertical: 8.0,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: Colors.black),
                  ),
                  elevation: 10,
                  shadowColor: Colors.black,
                ),
                child: Text(
                  "elevated button",
                  style: TextStyle(fontSize: 20.0, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        shape: CircleBorder(),
        backgroundColor: Colors.red,
      ),
    );
  }
}
