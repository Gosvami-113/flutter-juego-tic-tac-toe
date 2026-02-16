import 'package:flutter/material.dart';

void main() {
  runApp(TicTacToeApp());
}

class TicTacToeCell {
  String value;
  bool isRevealed;

  TicTacToeCell({this.value = '', this.isRevealed = false});
}

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tic Tac Toe',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: TicTacToeGame(),
    );
  }
}

class TicTacToeGame extends StatefulWidget {
  @override
  _TicTacToeGameState createState() => _TicTacToeGameState();
}

class _TicTacToeGameState extends State<TicTacToeGame> {
  List<TicTacToeCell> board = List.generate(9, (_) => TicTacToeCell());
  bool isXTurn = true;
  String winner = '';
  bool gameEnded = false;
  int xWins = 0;
  int oWins = 0;
  int draws = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tic Tac Toe'), backgroundColor: Colors.blue),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text(
                      'Jugador X',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '$xWins',
                      style: TextStyle(fontSize: 24, color: Colors.blue),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      'Empates',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '$draws',
                      style: TextStyle(fontSize: 24, color: Colors.grey),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      'Jugador O',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '$oWins',
                      style: TextStyle(fontSize: 24, color: Colors.red),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Container(
            padding: EdgeInsets.all(20),
            child: Text(
              gameEnded
                  ? (winner.isEmpty ? '¡Empate!' : '¡Ganó el jugador $winner!')
                  : 'Turno del jugador ${isXTurn ? 'X' : 'O'}',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),

          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1.0,
                child: Container(
                  margin: EdgeInsets.all(16),
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      childAspectRatio: 1.0,
                    ),
                    itemCount: 9,
                    itemBuilder: (context, index) {
                      return buildCell(board[index], index);
                    },
                  ),
                ),
              ),
            ),
          ),

          Container(
            padding: EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: resetGame,
                  child: Text('Nueva Partida'),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  ),
                ),
                ElevatedButton(
                  onPressed: resetScore,
                  child: Text('Reiniciar Marcador'),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCell(TicTacToeCell cell, int index) {
    return GestureDetector(
      onTap: () => makeMove(index),
      child: Container(
        margin: EdgeInsets.all(4),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.black, width: 2),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 4,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: Center(
          child: FittedBox(
            fit: BoxFit.contain,
            child: Text(
              cell.isRevealed ? cell.value : '',
              style: TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
                color: cell.value == 'X' ? Colors.blue : Colors.red,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void makeMove(int index) {
    if (!board[index].isRevealed && !gameEnded) {
      setState(() {
        board[index].isRevealed = true;
        board[index].value = isXTurn ? 'X' : 'O';
        checkWinner();
        isXTurn = !isXTurn;
      });
    }
  }

  void checkWinner() {
    List<List<int>> winningCombinations = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var combination in winningCombinations) {
      String a = board[combination[0]].value;
      String b = board[combination[1]].value;
      String c = board[combination[2]].value;

      if (a == b && b == c && a != '') {
        setState(() {
          winner = a;
          gameEnded = true;
          if (a == 'X') {
            xWins++;
          } else {
            oWins++;
          }
        });
        return;
      }
    }

    if (board.every((cell) => cell.isRevealed)) {
      setState(() {
        gameEnded = true;
        draws++;
      });
    }
  }

  void resetGame() {
    setState(() {
      board = List.generate(9, (_) => TicTacToeCell());
      isXTurn = true;
      winner = '';
      gameEnded = false;
    });
  }

  void resetScore() {
    setState(() {
      xWins = 0;
      oWins = 0;
      draws = 0;
      resetGame();
    });
  }
}
