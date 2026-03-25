import 'package:dars/dars6.dart';
import 'package:flutter/material.dart';

class NewPage extends StatelessWidget {
  const NewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("HOME PAGE")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return Dars6();
                // Navigator.pop(context);
                // Navigator.pushReplacement(context, MaterialPageRoute(builder:context))
              },
            ),
          );
        },
      ),
    );
  }
}
  