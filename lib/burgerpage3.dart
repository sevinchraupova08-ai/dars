import 'package:flutter/material.dart';

class Burgerpage3 extends StatefulWidget {
  const Burgerpage3({super.key});

  @override
  State<Burgerpage3> createState() => _Burgerpage3State();
}

class _Burgerpage3State extends State<Burgerpage3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          children: [
            Row(
              children: [
                Text("Cart", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "My Cart",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage("assets/images/gul.jpeg"),
                ),
              ],
            ),
            Row(children: [Text("3 items in your bag")]),
            SizedBox(height: 20),
            Container(
              height: 80,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.amber),
                    SizedBox(width: 10),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Delivery To      ",
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "221B Baker St.",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    SizedBox(width: 200),
                    ElevatedButton(
                      onPressed: () {},
                      child: Text(
                        "Change",
                        style: TextStyle(color: Colors.amber),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(14),
                  child: Image.asset("assets/images/slaw.jpg"),
                ),
                SizedBox(width: 7),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
