import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List users = [];

  Future getUsers() async {
    var url = Uri.parse("https://68a9cff5b115e6757ec277d.mockapi.io/users");
    var response = await http.get(url);

    if(response.statusCode == 200){
      setState(() {
        users = jsonDecode(response.body);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    getUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Users")),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index){

          var user = users[index];

          return Card(
            child: ListTile(
              title: Text(user["name"]),
              subtitle: Text("ID: ${user["id"]}"),
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(user: user),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}