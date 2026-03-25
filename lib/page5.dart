

import 'package:dars/messages.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Page5 extends StatefulWidget {
  const Page5({super.key});

  @override
  State<Page5> createState() => _Page5State();
}

int selectedIndex = 0;
bool like = false;
bool like2 = false;
bool like3 = false;
bool like4 = false;
int rang = 1;
int color = 1;
int slectedIndex = 0;

class _Page5State extends State<Page5> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "FoodGo",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                Container(
                  height: 40,
                  width: 40,
                  color: Colors.white,

                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                      bottomLeft: Radius.circular(12),
                      bottomRight: Radius.circular(12),
                    ),
                    child: Image.asset("assets/images/gul.jpeg"),
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Order your favourite food!"),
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
                            color: Colors.red,
                            shape: BoxShape.rectangle,
                            borderRadius: BorderRadius.all(Radius.circular(12)),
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
                          onPressed: () {
                            setState(() {
                              rang = 1;
                            });
                          },
                          style: TextButton.styleFrom(
                            backgroundColor: rang == 1
                                ? Colors.red
                                : Colors.grey.shade200,
                            shape: BeveledRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          child: Text(
                            "All",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        SizedBox(width: 30),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              rang = 2;
                            });
                          },
                          style: TextButton.styleFrom(
                            backgroundColor: rang == 2
                                ? Colors.red
                                : Colors.grey.shade200,
                            shape: BeveledRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          child: Text(
                            "Combos",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                        SizedBox(width: 30),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              rang = 3;
                            });
                          },
                          style: TextButton.styleFrom(
                            backgroundColor: rang == 3
                                ? Colors.red
                                : Colors.grey.shade200,
                            shape: BeveledRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          child: Text(
                            "Slider",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                        SizedBox(width: 30),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              rang = 4;
                            });
                          },
                          style: TextButton.styleFrom(
                            backgroundColor: rang == 4
                                ? Colors.red
                                : Colors.grey.shade200,
                            shape: BeveledRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          child: Text(
                            "Classic",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 34),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) {
                                        return Messages();
                                      },
                                    ),
                                  );
                                },
                                child: Container(
                                  height: 200,
                                  width: 150,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.shade500,
                                        blurRadius: 6,
                                        offset: Offset(0, 4),
                                      ),
                                    ],
                                    image: DecorationImage(
                                      image: AssetImage(
                                        "assets/images/burger.png",
                                      ),

                                      alignment: Alignment.topCenter,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Cheeseburger",
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text("Wendy's Burger"),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.star,
                                              color: Colors.amber,
                                            ),
                                            Text(
                                              "4.9",
                                              style: TextStyle(
                                                color: Colors.black,
                                              ),
                                            ),
                                            SizedBox(width: 40),
                                            IconButton(
                                              onPressed: () {
                                                setState(() {
                                                  like = !like;
                                                });
                                              },
                                              icon: Icon(
                                                like
                                                    ? Icons.favorite
                                                    : Icons.favorite_outline,
                                                color: like
                                                    ? Colors.red
                                                    : Colors.black,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 50),
                              Container(
                                height: 200,
                                width: 150,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.shade500,
                                      blurRadius: 6,
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                  image: DecorationImage(
                                    image: AssetImage(
                                      "assets/images/burger.png",
                                    ),
                                    alignment: Alignment.topCenter,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Hamburger",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text("Veggie Burger"),
                                      Row(
                                        children: [
                                          Icon(Icons.star, color: Colors.amber),
                                          Text(
                                            "4.8",
                                            style: TextStyle(
                                              color: Colors.black,
                                            ),
                                          ),
                                          SizedBox(width: 40),
                                          IconButton(
                                            onPressed: () {
                                              setState(() {
                                                like2 = !like2;
                                              });
                                            },
                                            icon: Icon(
                                              like2
                                                  ? Icons.favorite
                                                  : Icons.favorite_outline,
                                              color: like2
                                                  ? Colors.red
                                                  : Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 34),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) {
                                          return Messages();
                                        },
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 200,
                                    width: 150,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.shade500,
                                          blurRadius: 6,
                                          offset: Offset(0, 4),
                                        ),
                                      ],
                                      image: DecorationImage(
                                        image: AssetImage(
                                          "assets/images/burger.png",
                                        ),
                                        alignment: Alignment.topCenter,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Hamburger",
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text("Chicken Burger"),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.star,
                                                color: Colors.amber,
                                              ),
                                              Text(
                                                "4.6",
                                                style: TextStyle(
                                                  color: Colors.black,
                                                ),
                                              ),
                                              SizedBox(width: 40),
                                              IconButton(
                                                onPressed: () {
                                                  setState(() {
                                                    like3 = !like3;
                                                  });
                                                },
                                                icon: Icon(
                                                  like3
                                                      ? Icons.favorite
                                                      : Icons.favorite_outline,
                                                  color: like3
                                                      ? Colors.red
                                                      : Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 50),
                                Container(
                                  height: 200,
                                  width: 150,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.shade500,
                                        blurRadius: 6,
                                        offset: Offset(0, 4),
                                      ),
                                    ],
                                    image: DecorationImage(
                                      image: AssetImage(
                                        "assets/images/burger.png",
                                      ),
                                      alignment: Alignment.topCenter,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Hamburger",
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text("Fried Chicken Burger"),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.star,
                                              color: Colors.amber,
                                            ),
                                            Text(
                                              "4.5",
                                              style: TextStyle(
                                                color: Colors.black,
                                              ),
                                            ),
                                            SizedBox(width: 40),
                                            IconButton(
                                              onPressed: () {
                                                setState(() {
                                                  like4 = !like4;
                                                });
                                              },
                                              icon: Icon(
                                                like4
                                                    ? Icons.favorite
                                                    : Icons.favorite_outline,
                                                color: like4
                                                    ? Colors.red
                                                    : Colors.black,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 2),
                Column(
                  children: [
                    BottomNavigationBar(
                      onTap: (value) {
                        setState(() {
                          slectedIndex = value;
                        });
                      },
                      type: BottomNavigationBarType.fixed,
                      backgroundColor: Colors.red,
                      selectedItemColor: Colors.white,
                      unselectedItemColor: Colors.white,
                      showSelectedLabels: false,
                      showUnselectedLabels: false,
                      items: [
                        BottomNavigationBarItem(
                          icon: Column(
                            spacing: 5,
                            children: [
                              Icon(CupertinoIcons.home),
                              CircleAvatar(
                                backgroundColor: slectedIndex == 0
                                    ? Colors.white
                                    : Colors.transparent,
                                radius: 2,
                              ),
                            ],
                          ),
                          label: "",
                        ),

                        BottomNavigationBarItem(
                          icon: Column(
                            spacing: 5,
                            children: [
                              Icon(CupertinoIcons.person),
                              CircleAvatar(
                                backgroundColor: slectedIndex == 1
                                    ? Colors.white
                                    : Colors.transparent,
                                radius: 2,
                              ),
                            ],
                          ),

                          label: "",
                        ),
                        BottomNavigationBarItem(
                          icon: Column(
                            children: [
                              Icon(CupertinoIcons.chat_bubble),
                              CircleAvatar(
                                backgroundColor: slectedIndex == 2
                                    ? Colors.white
                                    : Colors.transparent,
                                radius: 2,
                              ),
                            ],
                          ),
                          label: "",
                        ),
                        BottomNavigationBarItem(
                          icon: Column(
                            children: [
                              Icon(Icons.favorite),
                              CircleAvatar(
                                backgroundColor: slectedIndex == 3
                                    ? Colors.white
                                    : Colors.transparent,
                                radius: 2,
                              ),
                            ],
                          ),
                          label: "",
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
