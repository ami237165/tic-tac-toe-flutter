import 'package:flutter/material.dart';

class WinningLinePainter extends CustomPainter{
  final List<int> winningCells;
  WinningLinePainter(this.winningCells);

  @override
  void paint(Canvas canvas,Size size){
    final paint = Paint()
    ..color = Colors.green
    ..strokeWidth = 2
    ..strokeCap = StrokeCap.round;
    final cellSize = size.width / 3;
    Offset start;
    Offset end;

    switch (winningCells.toString()) {
      case '[0, 1, 2]':
        start = Offset(20, cellSize / 2);
        end = Offset(size.width - 20, cellSize / 2);
        break;

      case '[3, 4, 5]':
        start = Offset(20, cellSize * 1.5);
        end = Offset(size.width - 20, cellSize * 1.5);
        break;

      case '[6, 7, 8]':
        start = Offset(20, cellSize * 2.5);
        end = Offset(size.width - 20, cellSize * 2.5);
        break;

      case '[0, 3, 6]':
        start = Offset(cellSize / 2, 20);
        end = Offset(cellSize / 2, size.height - 20);
        break;

      case '[1, 4, 7]':
        start = Offset(cellSize * 1.5, 20);
        end = Offset(cellSize * 1.5, size.height - 20);
        break;

      case '[2, 5, 8]':
        start = Offset(cellSize * 2.5, 20);
        end = Offset(cellSize * 2.5, size.height - 20);
        break;

      case '[0, 4, 8]':
        start = const Offset(20, 20);
        end = Offset(size.width - 20, size.height - 20);
        break;

      case '[2, 4, 6]':
        start = Offset(size.width - 20, 20);
        end = Offset(20, size.height - 20);
        break;

      default:
        return;
    }
    canvas.drawLine(start, end, paint);

  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}