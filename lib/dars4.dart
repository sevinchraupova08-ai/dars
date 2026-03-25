import 'package:flutter/material.dart';

class Dars4 extends StatelessWidget {
  const Dars4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 10.0,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  backgroundImage: AssetImage("assets/images/rasm.jpg"),
                  foregroundImage: NetworkImage("https://picsum.photos/300"),
                  child: Icon(Icons.home),
                ),
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  backgroundImage: AssetImage("assets/images/rasm.jpg"),
                  foregroundImage: NetworkImage("https://picsum.photos/300"),
                  child: Icon(Icons.home),
                ),
               
              ],
            ),
          ),
           ListTile(
                  onTap: () {},
                  tileColor: Colors.black,
                
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  contentPadding: EdgeInsets.zero,
                  visualDensity: VisualDensity(vertical: 4.0),
                  leading: CircleAvatar(
                    radius: 30.0,
                    backgroundImage: AssetImage("assets/images/rasm.i.webp"),
                  ),
                  title: Row(children: [Text("data"), Icon(Icons.check)]),
                  subtitle: Text("data",),
                  trailing: Icon(Icons.more_horiz),
                ),
        ],
      ),
    );
  }
}
