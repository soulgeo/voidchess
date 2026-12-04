import '../engine/types.dart';

bool pieceIsSelected(Piece? currentPiece, Player turnPlayer) {

  return (currentPiece != null && currentPiece.player == turnPlayer);
}