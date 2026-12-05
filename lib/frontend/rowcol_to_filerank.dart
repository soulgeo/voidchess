
String rowColToFileRank(int row, int col) {
  int rank = 8 - row;
  String file = String.fromCharCode(col + 97);
  return '$file$rank';
}