class DrawChecker {
  static bool isDraw(List<String> board){
    return board.every((cell) => cell.isNotEmpty);
  }
}