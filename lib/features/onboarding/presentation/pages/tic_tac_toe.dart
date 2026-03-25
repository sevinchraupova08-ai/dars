

import 'package:dars/features/onboarding/presentation/provider/tic_tac_toe_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TicTacToe extends StatefulWidget {
  const TicTacToe({super.key});

  @override
  State<TicTacToe> createState() => _TicTacToeState();
}

class _TicTacToeState extends State<TicTacToe> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.watch<TicTacToeProvider>().winner)),
      body: GridView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.all(20),
        itemCount: 9,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
            context.watch()<TicTacToeProvider>().isFinished ? null :()=> context.read<TicTacToeProvider>().onTap(index);
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 7),
                    blurRadius: 10,
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Text(
             context.watch<TicTacToeProvider>().items[index],
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              ),
            ),
          );
        },
      ),
      floatingActionButton: !context.watch<TicTacToeProvider>().isFinished
          ? null
          : FloatingActionButton(
              onPressed:context.read<TicTacToeProvider>().restart,
              child: Icon(Icons.refresh),
            ),
    );
  }
}
