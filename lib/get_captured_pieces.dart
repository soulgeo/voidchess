import 'package:voidchess/define_piece.dart';

//get captured pieces
class GetCapturedPieces {
  //hashmap to store a list of all possible captured pieces for each player
  Map<String, List<Piece>> capturedPieces = { 
   'white': <Piece>[wp, wp, wp, wp, wp, wp, wp, wp, wN, wN, wB, wB, wR, wR, wQ, wK],
   'black': <Piece>[bp, bp, bp, bp, bp, bp, bp, bp, bN, bN, bB, bB, bR, bR, bQ, bK],
  };

  List<Piece> get white => capturedPieces['white']!;
  List<Piece> get black => capturedPieces['black']!;
}

final capturedPieces = GetCapturedPieces();
