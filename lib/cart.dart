import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(9, 103, 141, 146),
      body: Column(
        children: [
          SizedBox(height: 50.0),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Column(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 20.0,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {},
                              style: IconButton.styleFrom(
                                backgroundColor: const Color.fromARGB(
                                  255,
                                  220,
                                  220,
                                  220,
                                ),
                                foregroundColor: Colors.white,
                                fixedSize: Size(50, 50),
                              ),
                              icon: Icon(Icons.keyboard_arrow_left),
                            ),

                            Text("Payment", style: TextStyle(fontSize: 20)),
                          ],
                        ),

                        Row(
                          spacing: 15,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 120,
                                  height: 100,

                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade300,

                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  alignment: Alignment.center,
                                  child: Icon(
                                    Icons.payment,
                                    color: Colors.orange,
                                  ),
                                ),
                                Text("Cash"),
                              ],
                            ),

                            Row(
                              spacing: 15,
                              children: [
                                Column(
                                  children: [
                                    Container(
                                      width: 120,
                                      height: 100,
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade300,
                                        borderRadius: BorderRadius.circular(
                                          10.0,
                                        ),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        "VISA",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontStyle: FontStyle.italic,
                                          color: const Color.fromARGB(
                                            255,
                                            13,
                                            56,
                                            91,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Text("Visa"),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Column(
                                      children: [
                                        Container(
                                          width: 120,
                                          height: 100,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            border: Border.all(
                                              color: Colors.orange,
                                              width: 3,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              10.0,
                                            ),
                                          ),
                                          alignment: Alignment.topRight,
                                          child: Icon(
                                            Icons.check_circle,
                                            color: Colors.orange,
                                          ),
                                        ),
                                        Text("Mastercard"),
                                      ],
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Column(
                                      children: [
                                        Container(
                                          width: 120,
                                          height: 100,
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade300,
                                            borderRadius: BorderRadius.circular(
                                              10.0,
                                            ),
                                          ),
                                          alignment: Alignment.center,
                                          child: Icon(
                                            Icons.payment,
                                            color: Colors.green,
                                          ),
                                        ),
                                        Text("Payment"),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 3),
                      ],
                    ),
                    Column(
                      children: [
                        Container(
                          height: 250,
                          width: 550,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Column(
                            spacing: 10,
                            children: [
                              SizedBox(height: 10),
                              Image(
                                image: NetworkImage(
                                  "https://picsum.photos/120",
                                ),
                              ),
                              Text(
                                "No master card added",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text("You can add a mastercard and"),
                              Text("save it for later"),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    TextField(
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        hintText: "+ ADD NEW",
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                  ],
                ),
                Row(
                  children: [
                    Text("TOTAL:"),
                    Text("\$96", style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            width: 550,
            height: 60,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              child: Text("PAY & CONFIRM"),
            ),
          ),
        ],
      ),
    );
  }
}





                  