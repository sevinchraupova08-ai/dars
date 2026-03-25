import 'package:flutter/material.dart';

class Telegram extends StatelessWidget {
  const Telegram({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 34, 150, 95),
        foregroundColor: Color.fromARGB(255, 255, 255, 255),

        leading: Icon(Icons.menu),
        title: Text("Plus Messe..."),
        actions: [
          Icon(Icons.lock_open),
          SizedBox(width: 10),
          Icon(Icons.search),
          SizedBox(width: 10),
          Icon(Icons.folder_outlined),
          Padding(padding: EdgeInsets.symmetric(horizontal: 10)),
        ],
      ),
      body: Container(
        width: 600,
        height: 80,
        decoration: BoxDecoration(color: Color.fromARGB(255, 34, 150, 95)),
        child: Container(
          height: 90,
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),

          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  radius: 30,
                  foregroundImage: NetworkImage("https://picsum.photos/300"),
                ),
                SizedBox(width: 20),

                CircleAvatar(
                  radius: 30,
                  foregroundImage: NetworkImage("https://picsum.photos/300"),
                ),
                SizedBox(width: 20),

                CircleAvatar(
                  radius: 30,
                  foregroundImage: NetworkImage("https://picsum.photos/300"),
                ),
                SizedBox(width: 20),

                CircleAvatar(
                  radius: 30,
                  foregroundImage: NetworkImage("https://picsum.photos/300"),
                ),
                SizedBox(width: 20),

                CircleAvatar(
                  radius: 30,
                  foregroundImage: NetworkImage("https://picsum.photos/300"),
                ),
                SizedBox(width: 20),

                CircleAvatar(
                  radius: 30,
                  foregroundImage: NetworkImage("https://picsum.photos/300"),
                ),SizedBox(width: 10,),
                CircleAvatar(
                  radius: 30,
                  foregroundImage: NetworkImage("https://picsum.photos/300"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
