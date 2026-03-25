import 'package:flutter/material.dart';

class Hommeworkk extends StatefulWidget {
  const Hommeworkk({super.key});

  @override
  State<Hommeworkk> createState() => _HommeworkkState();
}

class _HommeworkkState extends State<Hommeworkk> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Column(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "FoodGo",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    Align(alignment: Alignment.topRight),
                    Text(
                      "Order your favourite food!",
                      style: TextStyle(color: Colors.grey),
                    ),
                    SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: BorderSide(color: Colors.red),
                              ),
                              hintText: "Search",
                              prefixIcon: Icon(Icons.search),
                              hintStyle: TextStyle(fontWeight: FontWeight.bold),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0),
                                borderSide: BorderSide(color: Colors.red),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: 10),
                        Row(
                          children: [
                            Container(
                              height: 40,
                              width: 40,
                              decoration: BoxDecoration(
                                color: Colors.pink,
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(12),
                                ),
                              ),
                              child: Icon(Icons.tune, color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.pink,
                                foregroundColor: Colors.white,
                              ),
                              child: Text("All"),
                            ),
                            TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.grey,
                              ),
                              child: Text("Combos"),
                            ),
                            TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.grey,
                              ),
                              child: Text("Sliders"),
                            ),
                            TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.grey,
                              ),
                              child: Text("Class"),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Column(
                      children: [
                        Container(
                          height: 180,
                          width: 150,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                            image: DecorationImage(
                              image: AssetImage("assets/images/i.webp"),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Cheeseburger",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text("Wendys Burger"),
                              SizedBox(height: 10),
                              Row(
                                children: [
                                  Icon(Icons.star, color: Colors.amber),
                                  Text("4.9"),
                                  SizedBox(width: 60),
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(Icons.favorite),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          height: 180,
                          width: 150,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                            image: DecorationImage(
                              image: AssetImage("assets/images/i.webp"),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Hamburger",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text("Chicken Burger"),
                              SizedBox(height: 10),
                              Row(
                                children: [
                                  Icon(Icons.star, color: Colors.amber),
                                  Text("4.6"),
                                  SizedBox(width: 60),
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(Icons.favorite),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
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
