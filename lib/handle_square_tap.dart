import 'define_piece.dart';

int? handleSquareTap(Piece? currentPiece, String activeColor, row, col) {

  
  final index = row * 8 + col;
  if (currentPiece != null && currentPiece.color == activeColor) {
    return index;
  } 
  else {
    return null;
  }
}