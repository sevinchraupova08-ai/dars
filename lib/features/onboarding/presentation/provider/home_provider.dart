import 'package:flutter/material.dart';

class TicTacToeProvider with ChangeNotifier {
  List<String> board = List.generate(9, (_) => '');

  String currentPlayer = 'X'; 
  String winner = '';

  
  void makeMove(int index) {
    if (board[index] == '' && winner == '') {
      board[index] = currentPlayer;
      _checkWinner();
      currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
      notifyListeners();
    }
  }

  // G'olibni tekshirish
  void _checkWinner() {
    List<List<int>> winPatterns = [
      [0,1,2], [3,4,5], [6,7,8], 
      [0,3,6], [1,4,7], [2,5,8], 
      [0,4,8], [2,4,6]           
    ];

    for (var pattern in winPatterns) {
      if (board[pattern[0]] != '' &&
          board[pattern[0]] == board[pattern[1]] &&
          board[pattern[1]] == board[pattern[2]]) {
        winner = board[pattern[0]];
      }
    }

    
    if (!board.contains('') && winner == '') {
      winner = 'Draw';
    }
  }

  
  void resetGame() {
    board = List.generate(9, (_) => '');
    currentPlayer = 'X';
    winner = '';
    notifyListeners();
  }
}