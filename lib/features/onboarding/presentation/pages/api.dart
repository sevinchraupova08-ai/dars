import 'dart:convert';


import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Api extends StatelessWidget {
  Future<List> getPosts() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      headers: {'Accept': 'application/json'},
    );
    final data = jsonDecode(response.body);

    return data;
  }

  const Api({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("API")),
      body: FutureBuilder(
        future: getPosts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator.adaptive());
          } else if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          } else {
            return ListView.separated(
              itemCount: snapshot.data!.length,
              separatorBuilder: (context, index) => SizedBox(height: 10),
              itemBuilder: (context, index) {
                final post = snapshot.data![index];
                return Card(
                  child: ListTile(
                    title: Text(post["name"]),
                    subtitle: Text(post["id"]),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
