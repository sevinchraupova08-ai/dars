
import 'package:flutter/material.dart';

class Burgerpage extends StatefulWidget {
  const Burgerpage({super.key});

  @override
  State<Burgerpage> createState() => _BurgerpageState();
}

class _BurgerpageState extends State<Burgerpage> {
  List<Map> categories = [
    {"label": "All", "icon": Icons.abc},
    {"label": "Burgers", "icon": Icons.ac_unit_rounded},
    {"label": "Pizza", "icon": Icons.add_outlined},
    {"label": "Drinks", "icon": Icons.add_ic_call_rounded},
    {"label": "Desserts", "icon": Icons.home},
    {"label": "Coffee", "icon": Icons.ac_unit},
  ];
  int count = 1;
  bool isPlus = true;
  bool isPlus2 = true;
  int selectedCategory = 0;
  bool like = false;
  bool like2 = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Text("Home", style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              SizedBox(height: 40),
              Row(children: [Text("Delivering to")]),
              Row(
                children: [
                  Icon(Icons.location_on, color: Colors.amber),
                  Text(
                    "221B Bakery St.",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Icon(Icons.keyboard_arrow_down),
                  SizedBox(width: 280),
                  CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage("assets/images/gul.jpeg"),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24.0),
                          borderSide: BorderSide(color: Colors.red),
                        ),
                        hintText: "Search,for burgers,pizza....",
                        prefixIcon: Icon(Icons.search),

                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(34.0),
                          borderSide: BorderSide(color: Colors.red),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Row(
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.amber,
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.all(Radius.circular(14)),
                        ),
                        child: Icon(Icons.tune, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(16),
                child: Image(image: AssetImage("assets/images/yghhhg.webp")),
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Categories",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "See All",
                      style: TextStyle(color: Colors.amber),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 150,
                child: ListView.separated(
                  itemCount: categories.length,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  separatorBuilder: (context, index) => SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    return _buildCategoryItem(
                      label: categories[index]["label"],
                      icon: categories[index]["icon"],
                      isSelected: selectedCategory == index,
                      onTap: () {
                        setState(() {
                          selectedCategory = index;
                        });
                      },
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Top Rated",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.arrow_right_alt),
                  ),
                ],
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 26),
                    child: Container(
                      height: 200,
                      width: 150,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              Image.asset(
                                "assets/images/yghhhg.webp",
                                fit: BoxFit.cover,
                                height: 100,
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
                                      : Icons.favorite_outline,
                                  color: like ? Colors.red : Colors.black,
                                ),
                              ),
                            ],
                          ),

                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                Text(
                                  "Beef Cheeseburger",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.star_border_outlined,
                                  size: 16,
                                  color: Colors.amber,
                                ),
                                Text(
                                  "4.8",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 2),
                                Text(
                                  "[1 2k]",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 8,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "\$12.50",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                CircleAvatar(
                                  radius: 10,
                                  backgroundColor: Colors.amber,
                                  child: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        isPlus = !isPlus;
                                      });
                                    },
                                    icon: Icon(
                                      isPlus ? Icons.add : Icons.remove,
                                      color: Colors.black,
                                    ),
                                    iconSize: 12,
                                    padding: EdgeInsets.zero,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 50),
                  Container(
                    height: 200,
                    width: 150,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            Image.asset(
                              "assets/images/coffe.jpg",
                              fit: BoxFit.cover,
                              height: 100,
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  like2 = !like2;
                                });
                              },
                              icon: Icon(
                                like2 ? Icons.favorite : Icons.favorite_outline,
                                color: like2 ? Colors.red : Colors.black,
                              ),
                            ),
                          ],
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Text(
                                "Margherita Pizza",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Row(
                            children: [
                              Icon(
                                Icons.star_border_outlined,
                                size: 16,
                                color: Colors.amber,
                              ),
                              Text(
                                "4.5",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              SizedBox(width: 2),
                              Text(
                                "[850]",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 8,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "\$15.00",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              CircleAvatar(
                                radius: 10,
                                backgroundColor: Colors.amber,
                                child: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      isPlus = !isPlus;
                                    });
                                  },
                                  icon: Icon(
                                    isPlus ? Icons.add : Icons.remove,
                                    color: Colors.black,
                                  ),
                                  iconSize: 12,
                                  padding: EdgeInsets.zero,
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
              BottomNavigationBar(
                items: [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.home),
                    label: "Home",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.search),
                    label: "Explore",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.card_travel),
                    label: "Cart",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.person),
                    label: "Profile",
                  ),
                ],
                selectedItemColor: Colors.amber,
                unselectedItemColor: Colors.grey,
                
                showUnselectedLabels: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryItem({
    required String label,
    required IconData icon,
    required bool isSelected,
    required Function onTap,
  }) {
    return Column(
      spacing: 10,
      children: [
        SizedBox.shrink(),
        InkWell(
          onTap: () {
            onTap();
          },
          borderRadius: BorderRadius.circular(100),
          child: Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              color: isSelected ? Colors.amber : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? Colors.amber : Colors.grey,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: -3),
                        blurRadius: 20,
                        offset: Offset(0, 10),
                      ),
                    ]
                  : null,
            ),
            alignment: Alignment.center,
            child: Icon(icon),
          ),
        ),
        Text("label"),
      ],
    );
  }
}
