import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiUyIshi extends StatefulWidget {
  const ApiUyIshi({super.key});

  @override
  State<ApiUyIshi> createState() => _ApiUyIshiState();
}

class _ApiUyIshiState extends State<ApiUyIshi> {
  Future<List> getPosts() async {
    final response = await http.get(
      Uri.parse('https://68a9cff5b115e6757ec277d.mockapi.io/users'),
      headers: {'Accept': 'application/json'},
    );

    final data = jsonDecode(response.body);
    return data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('API')),
      body: FutureBuilder(
        future: getPosts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          } else {
            return ListView.separated(
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    title: Text(snapshot.data![index]['name']),
                    subtitle: Text(snapshot.data![index]['id']),
                  ),
                );
              },
              separatorBuilder: (context, index) => SizedBox(height: 10),
              itemCount: snapshot.data!.length,
            );
          }
        },
      ),
    );
  }
}
