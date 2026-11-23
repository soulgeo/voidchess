import 'package:voidchess/define_piece.dart';

const __ = null;

class Board {
  List<List<Piece?>> grid = [
    [bR, bN, bB, bQ, bK, bB, bN, bR],
    [bp, bp, bp, bp, bp, bp, bp, bp],
    [__, __, __, __, __, __, __, __],
    [__, __, __, __, __, __, __, __],
    [__, __, __, __, __, __, __, __],
    [__, __, __, __, __, __, __, __],
    [wp, wp, wp, wp, wp, wp, wp, wp],
    [wR, wN, wB, wQ, wK, wB, wN, wR],
  ];
}

final Board activeBoard = Board();