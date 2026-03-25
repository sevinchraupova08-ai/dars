
import 'package:flutter/material.dart';

class UyIshi extends StatefulWidget {
  const UyIshi({super.key});

  @override
  State<UyIshi> createState() => _UyIshiState();
}

class _UyIshiState extends State<UyIshi> {
  bool isBlue = false;
  int slectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.lock),
                  Text(
                    "jacob_w",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  Icon(Icons.expand_more),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 38,
                      backgroundColor: Colors.grey.shade300,
                      child: CircleAvatar(
                        radius: 36,
                        backgroundImage: AssetImage(
                          "assets/images/bhvhbjv.jpg",
                        ),
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Text("54", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("Posts"),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "834",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text("Followers"),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "162",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text("Following"),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Text(
                    "Jacob West",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Text("Digital goodies designer"),
                  SizedBox(width: 3),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "@pixsellz",
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(children: [Text("Everything is designed.")]),
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  isBlue = !isBlue;
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Container(
                  height: 30,
                  width: double.infinity,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isBlue ? Colors.blue : Colors.white,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    "Edit Profile",
                    style: TextStyle(
                      color: isBlue ? Colors.white : Colors.black,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 30,
                        child: CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.grey.shade300,
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 26,
                            child: IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.add),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 2),
                      Text("New"),
                    ],
                  ),
                  SizedBox(width: 40),

                  Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.grey.shade300,
                          child: CircleAvatar(
                            radius: 26,
                            backgroundImage: AssetImage(
                              "assets/images/friend.jpg",
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 2),
                      Text("Friends"),
                    ],
                  ),
                  SizedBox(width: 40),
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.grey.shade300,
                          child: CircleAvatar(
                            radius: 26,
                            backgroundImage: AssetImage(
                              "assets/images/sport.webp",
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 2),
                      Text("Sport"),
                    ],
                  ),
                  SizedBox(width: 40),
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.grey.shade300,
                          child: CircleAvatar(
                            radius: 26,
                            backgroundImage: AssetImage(
                              "assets/images/design.avif",
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 2),
                      Text("Designed"),
                    ],
                  ),
                ],
              ),
            ),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    IconButton(onPressed: () {}, icon: Icon(Icons.grid_view)),
                  ],
                ),

                SizedBox(width: 200),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.person, color: Colors.grey),
                ),
              ],
            ),
            SingleChildScrollView(
              child: Column(
                children: [
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 6,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 2,
                      mainAxisSpacing: 2,
                      childAspectRatio: 1,
                    ),
                    itemBuilder: (context, index) {
                      return ClipRRect(
                        child: Image.asset(
                          "assets/images/coffe.jpg",
                          fit: BoxFit.cover,
                        ),
                      );
                    },
                  ),
                ],
              ),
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
                  backgroundColor: Colors.white,
                  selectedItemColor: Colors.black,
                  unselectedItemColor: Colors.black,
                  showSelectedLabels: false,
                  showUnselectedLabels: false,
                  items: [
                    BottomNavigationBarItem(
                      icon: Column(
                        spacing: 5,
                        children: [Icon(Icons.home_outlined)],
                      ),
                      label: "",
                    ),

                    BottomNavigationBarItem(
                      icon: Column(spacing: 5, children: [Icon(Icons.search)]),

                      label: "",
                    ),
                    BottomNavigationBarItem(
                      icon: Column(children: [Icon(Icons.add_box_outlined)]),
                      label: "",
                    ),
                    BottomNavigationBarItem(
                      icon: Column(children: [Icon(Icons.favorite_outline)]),
                      label: "",
                    ),
                    BottomNavigationBarItem(
                      icon: Column(children: [Icon(Icons.circle_outlined)]),
                      label: "",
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
