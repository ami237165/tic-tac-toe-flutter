import 'package:flutter/material.dart';
import 'package:tic_tac_toe/utils/draw_checker.dart';
import 'package:tic_tac_toe/utils/winner_checker.dart';
import 'package:tic_tac_toe/utils/winning_line_painter.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  List<String> board = List.filled(9, '');
  bool isXTurn = true;
  String? winner;
  bool isDraw = false;
  List<int> winningCells = [];
  int scoreX = 0;
  int scoreO = 0;
  bool roundOneCompleted = false;
  List<int> moveHistory = [];
  Future<void> onCellTap(int index) async {
    if (board[index].isNotEmpty) return;
    if (winner != null || isDraw) return;
    setState(() {
      board[index] = isXTurn ? 'x' : '0';
      moveHistory.add(index);
      winner = WinnerChecker.checkWinner(board)?['winner'];
      if (winner == null) {
        isDraw = DrawChecker.isDraw(board);
      }
      if (winner == null && !isDraw) {
        isXTurn = !isXTurn;
      }
      if (isDraw) {
        roundOneCompleted = true;
        isXTurn = !isXTurn;
        board = List.filled(9, '');
        moveHistory = [];


      }
    });
    if (winner != null) {
      winningCells = WinnerChecker.checkWinner(board)?['pattern'];
      await Future.delayed(const Duration(seconds: 2));
      setState(() {
        winner == 'x' ? scoreX++ : scoreO++;
        isXTurn = winner == 'x' ? true : false;
        board = List.filled(9, '');
        // isXTurn = true;
        winner = null;
        isDraw = false;
        winningCells = [];
        roundOneCompleted = true;
        moveHistory = [];
      });
    }
  }

  void undoMove() {
    if (moveHistory.isEmpty) return;

    setState(() {
      final lastMove = moveHistory.removeLast();

      board[lastMove] = '';

      isXTurn = !isXTurn;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text('Tic Tac Toe'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "X: $scoreX",
                  style: TextStyle(color: Colors.blue, fontSize: 24),
                ),
                Text(
                  "O: $scoreO",
                  style: TextStyle(color: Colors.red, fontSize: 24),
                ),
              ],
            ),
            Text(
              winner != null
                  ? 'Winner $winner'
                  : isDraw
                  ? 'Game Draw'
                  : 'Current Turn: ${isXTurn ? 'x' : '0'} ',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 40,
              child: Visibility(
                visible: moveHistory.isNotEmpty && winner == null && !isDraw,
                maintainSize: true,
                maintainAnimation: true,
                maintainState: true,
                child: GestureDetector(
                  onTap: undoMove,
                  child: Icon(Icons.undo, color: Colors.grey.shade600),
                ),
              ),
            ),

            //game board
            Expanded(
              child: Center(
                child: AspectRatio(
                  aspectRatio: 1,

                  child: Stack(
                    children: [
                      GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 9,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                            ),
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () => onCellTap(index),
                            child: Container(
                              // margin: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                border: Border(
                                  right: index % 3 != 2
                                      ? const BorderSide(
                                          color: Color.fromARGB(
                                            255,
                                            146,
                                            143,
                                            143,
                                          ),
                                          width: 5,
                                        )
                                      : BorderSide.none,
                                  bottom: index < 6
                                      ? const BorderSide(
                                          color: Color.fromARGB(
                                            255,
                                            146,
                                            143,
                                            143,
                                          ),
                                          width: 5,
                                        )
                                      : BorderSide.none,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  board[index],
                                  style: TextStyle(
                                    fontSize: 60,
                                    fontWeight: FontWeight.normal,
                                    color: winningCells.contains(index)
                                        ? Colors.green
                                        : board[index] == 'x'
                                        ? Colors.blue
                                        : Colors.red,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      if (winningCells.isNotEmpty)
                        CustomPaint(
                          size: Size.infinite,
                          painter: WinningLinePainter(winningCells),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: Visibility(
                visible: roundOneCompleted,
                maintainSize: true,
                maintainAnimation: true,
                maintainState: true,
                child: ElevatedButton(
                  onPressed: () async {
                    final shouldReset = await showDialog<bool>(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          title: const Row(
                            children: [
                              Icon(Icons.refresh),
                              SizedBox(width: 8),
                              Text('Restart Game'),
                            ],
                          ),
                          content: const Text(
                            'Are you sure you want to restart the game? All scores will be reset.',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Cancel'),
                            ),
                            FilledButton.icon(
                              onPressed: () => Navigator.pop(context, true),
                              icon: const Icon(Icons.check),
                              label: const Text('Yes'),
                            ),
                          ],
                        );
                      },
                    );
                    if (shouldReset == true) {
                      setState(() {
                        board = List.filled(9, '');
                        isXTurn = true;
                        winner = null;
                        isDraw = false;
                        winningCells = [];
                        scoreO = 0;
                        scoreX = 0;
                        roundOneCompleted = false;
                        moveHistory = [];
                      });
                    }
                  },
                  child: const Text(
                    'Restart Game',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
