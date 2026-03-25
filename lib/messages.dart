import 'package:flutter/material.dart';

class Messages extends StatefulWidget {
  const Messages({super.key});

  @override
  State<Messages> createState() => _MessagesState();
}

class _MessagesState extends State<Messages> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: SizedBox(height: 100,child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 10,
       itemBuilder:(context,index){
        return Container(
          height: 100,
          width: 100,
          color: Colors.red,
          margin: EdgeInsets.all(8),
        );
       }),)));
  }
}
