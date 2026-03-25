import 'package:flutter/material.dart';

class TicTacToeProvider extends ChangeNotifier {
  List<String> items = List.filled(9, '');
  bool isX = true;
  String winner = '';
  bool isFinished = false;

  void onTap(int index) {
    if (items[index].isNotEmpty) return;
    if (isX) {
      items[index] = 'X';
    } else {
      items[index] = '0';
    }
    isX = !isX;
    _checkWinnerX();
    _checkWinner0();
    _checkDraw();
    if (winner.isNotEmpty) {
      isFinished = true;
    }
    notifyListeners();
  }

  void _checkWinnerX() {
    if (items[0] == 'X' && items[0] == items[1] && items[1] == items[2]) {
      winner = 'X won';
    } else if (items[3] == 'X' &&
        items[3] == items[4] &&
        items[4] == items[5]) {
      winner = 'X won';
    } else if (items[6] == 'X' &&
        items[6] == items[7] &&
        items[7] == items[8]) {
      winner = 'X won';
    }
  }

  void _checkWinner0() {
    if (items[0] == '0' && items[0] == items[1] && items[1] == items[2]) {
      winner = '0 won';
    } else if (items[3] == '0' &&
        items[3] == items[4] &&
        items[4] == items[5]) {
      winner = '0 won';
    } else if (items[6] == '0' &&
        items[6] == items[7] &&
        items[7] == items[8]) {
      winner = '0 won';
    }
  }

  void _checkDraw() {
    for (var item in items) {
      if (item.isEmpty) return;
    }
    if (winner.isEmpty) {
      winner = 'Draw';
    }
  }

  void restart() {
    items = List.filled(9, '');
    winner = '';
    isFinished = false;
    notifyListeners();
  }
}