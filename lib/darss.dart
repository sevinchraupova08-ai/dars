import 'package:flutter/material.dart';

class Darss extends StatefulWidget {
  const Darss({super.key});

  @override
  State<Darss> createState() => _DarssState();
}

class _DarssState extends State<Darss> {
  final controller = PageController();
  int page = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () {
                controller.animateToPage(
                  2,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              },
              child: Text("skip"),
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            height: 502,
            child: PageView(
              controller: controller,
              onPageChanged: (value) {
                setState(() {
                  page = value;
                });
              },
              children: [
                Column(
                  children: [
                    Image.asset("assets/images/tomato.jpg"),
                    Text(
                      "Now reading books",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "will be easier",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Discover new worlds, join a vibrant reading",
                      style: TextStyle(color: Colors.grey),
                    ),
                    Text(
                      "Start your reading adventure effortlessy with us",
                      style: TextStyle(color: Colors.grey),
                    ),
                    Text(
                      "Discover new worlds, join a vibrant reading",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Image.asset("assets/images/tomato.png"),
                    Text(
                      "Your Bookish Soulmate",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Awaits",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Let us be your guide to the perfect read",
                      style: TextStyle(color: Colors.grey),
                    ),
                    Text(
                      "Discover books tailored to your tastes",
                      style: TextStyle(color: Colors.grey),
                    ),
                    Text(
                      "for a truly rewarding experience",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Image.asset("assets/images/tomato.jpg"),
                    Text(
                      "Start Your Adventure",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      " ",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Ready to embark on a quest for",
                      style: TextStyle(color: Colors.grey),
                    ),
                    Text(
                      "inspiration and knowledge? Your ",
                      style: TextStyle(color: Colors.grey),
                    ),
                    Text(
                      "adventure begins now. Let's go!",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10,
            children: [
              CircleAvatar(
                radius: 5,
                backgroundColor: page == 0 ? Colors.purple : Colors.grey,
              ),
              CircleAvatar(
                radius: 5,
                backgroundColor: page == 1 ? Colors.purple : Colors.grey,
              ),
              CircleAvatar(
                radius: 5,
                backgroundColor: page == 2 ? Colors.purple : Colors.grey,
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Container(
              height: 50,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 97, 44, 105),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Center(
                child: TextButton(
                  onPressed: () {
                    controller.nextPage(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: Text(
                    "Continue",
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Container(
              height: 50,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 241, 239, 239),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Center(
                child: TextButton(
                  onPressed: () {
                    if (page != 0) {
                      controller.previousPage(
                        duration: Duration(milliseconds: 500),
                        curve: Curves.bounceIn,
                      );
                    }
                  },
                  child: Text(
                    "Sign in",
                    style: TextStyle(
                      color: Color.fromARGB(255, 97, 44, 105),
                      fontSize: 22,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
