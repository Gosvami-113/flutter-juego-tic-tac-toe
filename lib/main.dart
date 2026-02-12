import 'package:flutter/material.dart';

void main() {
  runApp(TicTacToeApp());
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
  List<String> board = List.filled(9, '');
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
          // Marcador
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

          // Turno actual
          Container(
            padding: EdgeInsets.all(20),
            child: Text(
              gameEnded
                  ? (winner.isEmpty ? '¡Empate!' : '¡Ganó el jugador $winner!')
                  : 'Turno del jugador ${isXTurn ? 'X' : 'O'}',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),

          // Tablero
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1.0,
                child: Container(
                  margin: EdgeInsets.all(20),
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 5,
                      mainAxisSpacing: 5,
                    ),
                    itemCount: 9,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () => makeMove(index),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            border: Border.all(color: Colors.black, width: 2),
                          ),
                          child: Center(
                            child: Text(
                              board[index],
                              style: TextStyle(
                                fontSize: 50,
                                fontWeight: FontWeight.bold,
                                color: board[index] == 'X'
                                    ? Colors.blue
                                    : Colors.red,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),

          // Botones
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

  void makeMove(int index) {
    if (board[index] == '' && !gameEnded) {
      setState(() {
        board[index] = isXTurn ? 'X' : 'O';
        checkWinner();
        isXTurn = !isXTurn;
      });
    }
  }

  void checkWinner() {
    // Combinaciones ganadoras
    List<List<int>> winningCombinations = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8], // Filas
      [0, 3, 6], [1, 4, 7], [2, 5, 8], // Columnas
      [0, 4, 8], [2, 4, 6], // Diagonales
    ];

    for (var combination in winningCombinations) {
      String a = board[combination[0]];
      String b = board[combination[1]];
      String c = board[combination[2]];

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

    // Verificar empate
    if (!board.contains('')) {
      setState(() {
        gameEnded = true;
        draws++;
      });
    }
  }

  void resetGame() {
    setState(() {
      board = List.filled(9, '');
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
