import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {

  final Map user;

  DetailPage({required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Detail")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text("Ism: ${user["name"]}", style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),

            Text("Familiya: ${user["username"]}", style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),

            Text("Yashash joyi: ${user["address"]["city"]}",
                style: TextStyle(fontSize: 20)),

          ],
        ),
      ),
    );
  }
}