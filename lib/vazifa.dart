import 'package:flutter/material.dart';

class Vazifa extends StatefulWidget {
  const Vazifa({super.key});

  @override
  State<Vazifa> createState() => _VazifaState();
}

class _VazifaState extends State<Vazifa> {
  String gender = "male";
  bool like = false;
  bool like2 = false;
  bool like3 = false;
  bool like4 = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  radius: 20,
                  foregroundImage: AssetImage("assets/images/man.jpg"),
                ),
                DropdownButton(
                  borderRadius: BorderRadius.circular(20),
                  dropdownColor: Colors.white,
                  underline: SizedBox(),
                  items: [
                    DropdownMenuItem(value: "men", child: Text("men")),
                    DropdownMenuItem(value: "women", child: Text("women")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      gender = value!;
                    });
                  },
                ),
                Container(
                  height: 35,
                  width: 35,
                  decoration: BoxDecoration(
                    color: Colors.purple,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Icon(Icons.shopping_bag_outlined, color: Colors.white),
                ),
              ],
            ),
            SizedBox(height: 15),
            Column(
              children: [
                TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28.0),
                    ),
                    hintText: "Search",
                    prefixIcon: Icon(Icons.search),
                    hintStyle: TextStyle(fontWeight: FontWeight.bold),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24.0),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Categories",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "See All",
                          style: TextStyle(color: Colors.black, fontSize: 18),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Column(
                  children: [
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CircleAvatar(
                                radius: 30,
                                foregroundImage: AssetImage(
                                  "assets/images/hoodi.jpg",
                                ),
                              ),
                              SizedBox(width: 20),
                              CircleAvatar(
                                radius: 30,
                                foregroundImage: AssetImage(
                                  "assets/images/man.jpg",
                                ),
                              ),
                              SizedBox(width: 20),
                              CircleAvatar(
                                radius: 30,
                                foregroundImage: AssetImage(
                                  "assets/images/man.jpg",
                                ),
                              ),
                              SizedBox(width: 20),
                              CircleAvatar(
                                radius: 30,
                                foregroundImage: AssetImage(
                                  "assets/images/shoess.webp",
                                ),
                              ),
                              SizedBox(width: 20),
                              CircleAvatar(
                                radius: 30,
                                foregroundImage: AssetImage(
                                  "assets/images/acoss.webp",
                                ),
                              ),
                              SizedBox(width: 20),
                              CircleAvatar(
                                radius: 30,
                                foregroundImage: AssetImage(
                                  "assets/images/man.jpg",
                                ),
                              ),

                              SizedBox(width: 20),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Hoodies"),
                            Text("Shorts"),
                            Text("Shoes"),
                            Text("Bag"),
                            Text("Accessories"),
                            Text("Jacket"),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Column(
                        children: [
                          SingleChildScrollView(
                            scrollDirection: Axis.vertical,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Top Selling",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "See All",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Column(
                              children: [
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    spacing: 10,
                                    children: [
                                      Container(
                                        height: 200,
                                        width: 140,
                                        decoration: BoxDecoration(
                                          color: const Color.fromARGB(
                                            255,
                                            201,
                                            198,
                                            198,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.vertical,
                                          child: Column(
                                            children: [
                                              Stack(
                                                alignment: Alignment.topRight,
                                                children: [
                                                  Image(
                                                    image: AssetImage(
                                                      "assets/images/i (4).webp",
                                                    ),
                                                    height: 150,
                                                    width: 140,
                                                    fit: BoxFit.cover,
                                                  ),
                                                  IconButton(
                                                    onPressed: () {
                                                      setState(() {
                                                        like = !like;
                                                      });
                                                    },
                                                    icon: Icon(
                                                      like
                                                          ? Icons.favorite
                                                          : Icons
                                                                .favorite_outline,
                                                      color: like
                                                          ? Colors.red
                                                          : Colors.black,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 5),
                                              Row(
                                                children: [
                                                  Text(
                                                    "Men's Harrington Jacket",
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 5),
                                              Column(
                                                children: [
                                                  Row(
                                                    children: [
                                                      Text(
                                                        "\$148.00",
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Container(
                                        height: 200,
                                        width: 140,
                                        decoration: BoxDecoration(
                                          color: const Color.fromARGB(
                                            255,
                                            201,
                                            198,
                                            198,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Column(
                                          children: [
                                            Stack(
                                              alignment: Alignment.topRight,
                                              children: [
                                                Image(
                                                  image: AssetImage(
                                                    "assets/images/slider.jpeg",
                                                  ),
                                                  height: 150,
                                                  width: 140,
                                                  fit: BoxFit.cover,
                                                ),
                                                IconButton(
                                                  onPressed: () {
                                                    setState(() {
                                                      like2 = !like2;
                                                    });
                                                  },
                                                  icon: Icon(
                                                    like2
                                                        ? Icons.favorite
                                                        : Icons
                                                              .favorite_outline,
                                                    color: like2
                                                        ? Colors.red
                                                        : Colors.black,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 5),
                                            Row(
                                              children: [
                                                Text(
                                                  "Max Cirro Men's Sliders",
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 5),
                                            Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(
                                                      "\$55.00",
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        height: 200,
                                        width: 140,
                                        decoration: BoxDecoration(
                                          color: const Color.fromARGB(
                                            255,
                                            201,
                                            198,
                                            198,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Column(
                                          children: [
                                            Stack(
                                              alignment: Alignment.topRight,
                                              children: [
                                                Image(
                                                  image: AssetImage(
                                                    "assets/images/i (4).webp",
                                                  ),
                                                  height: 150,
                                                  width: 140,
                                                  fit: BoxFit.cover,
                                                ),
                                                IconButton(
                                                  onPressed: () {
                                                    setState(() {
                                                      like3 = !like3;
                                                    });
                                                  },
                                                  icon: Icon(
                                                    like3
                                                        ? Icons.favorite
                                                        : Icons
                                                              .favorite_outline,
                                                    color: like3
                                                        ? Colors.red
                                                        : Colors.black,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 5),
                                            Row(
                                              children: [
                                                Text(
                                                  "Men's Harrington Jacket",
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 5),
                                            Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(
                                                      "\$148.00",
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        height: 200,
                                        width: 140,
                                        decoration: BoxDecoration(
                                          color: const Color.fromARGB(
                                            255,
                                            201,
                                            198,
                                            198,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Column(
                                          children: [
                                            Stack(
                                              alignment: Alignment.topRight,
                                              children: [
                                                Image(
                                                  image: AssetImage(
                                                    "assets/images/acoss.webp",
                                                  ),
                                                  height: 150,
                                                  width: 140,
                                                  fit: BoxFit.cover,
                                                ),
                                                IconButton(
                                                  onPressed: () {
                                                    setState(() {
                                                      like4 = !like4;
                                                    });
                                                  },
                                                  icon: Icon(
                                                    like4
                                                        ? Icons.favorite
                                                        : Icons
                                                              .favorite_outline,
                                                    color: like4
                                                        ? Colors.red
                                                        : Colors.black,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 5),
                                            Row(
                                              children: [
                                                Text(
                                                  "Men's Optical Glasses",
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 5),
                                            Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(
                                                      "\$148.00",
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),SizedBox(height: 15,),
                    SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Column(
                        children: [
                          SingleChildScrollView(scrollDirection: Axis.horizontal,
                            child: Row(spacing: 10,
                              children: [
                                Container(
                                  height: 200,
                                  width: 140,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                      255,
                                      201,
                                      198,
                                      198,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    children: [
                                      Stack(
                                        alignment: Alignment.topRight,
                                        children: [
                                          Image(
                                            image: AssetImage(
                                              "assets/images/acoss.webp",
                                            ),
                                            height: 150,
                                            width: 140,
                                            fit: BoxFit.cover,
                                          ),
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
                                      SizedBox(height: 5),
                                      Row(
                                        children: [
                                          Text(
                                            "Men's Optical Glasses",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 5),
                                      Column(
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                "\$55.00",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  height: 200,
                                  width: 140,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                      255,
                                      201,
                                      198,
                                      198,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    children: [
                                      Stack(
                                        alignment: Alignment.topRight,
                                        children: [
                                          Image(
                                            image: AssetImage(
                                              "assets/images/shoess.webp",
                                            ),
                                            height: 150,
                                            width: 140,
                                            fit: BoxFit.cover,
                                          ),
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
                                      SizedBox(height: 5),
                                      Row(
                                        children: [
                                          Text(
                                            " Men's Bag",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 5),
                                      Column(
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                "\$40.00",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  height: 200,
                                  width: 140,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                      255,
                                      201,
                                      198,
                                      198,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    children: [
                                      Stack(
                                        alignment: Alignment.topRight,
                                        children: [
                                          Image(
                                            image: AssetImage(
                                              "assets/images/slider.jpeg",
                                            ),
                                            height: 150,
                                            width: 140,
                                            fit: BoxFit.cover,
                                          ),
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
                                      SizedBox(height: 5),
                                      Row(
                                        children: [
                                          Text(
                                            "Max Cirro Men's Sliders",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 5),
                                      Column(
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                "\$55.00",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  height: 200,
                                  width: 140,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                      255,
                                      201,
                                      198,
                                      198,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    children: [
                                      Stack(
                                        alignment: Alignment.topRight,
                                        children: [
                                          Image(
                                            image: AssetImage(
                                              "assets/images/i (4).webp",
                                            ),
                                            height: 150,
                                            width: 140,
                                            fit: BoxFit.cover,
                                          ),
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
                                      SizedBox(height: 5),
                                      Row(
                                        children: [
                                          Text(
                                            " Men's Harrinton Jacket",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 5),
                                      Column(
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                "\$148.00",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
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
      ),
    );
  }
}
