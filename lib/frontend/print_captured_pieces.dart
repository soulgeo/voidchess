import 'package:flutter/material.dart';
import 'package:voidchess/frontend/printed_piece.dart';
import '../engine/types.dart';

class PrintCapturedPieces extends StatelessWidget {
  final String color; //white or black
  final Map<String,List<Piece>> capturedPieces;

  const PrintCapturedPieces({
    super.key, 
    required this.color,
    required this.capturedPieces
    });
  
  double widthFactorFor(PieceType type) {
    switch(type) {
      case PieceType.pawn:
        return 0.4; 
      case PieceType.queen || PieceType.king:
        return 0.75;
      default:
        return 0.65;
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final coloredCapturedPieces = capturedPieces[color] ?? const <Piece>[];

    return 
    Row(
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      children: [
        for (final piece in coloredCapturedPieces) 
        Align(
          widthFactor: widthFactorFor(piece.type),
          child: PrintedPiece(piece: piece, width: 22, height: 22)
        ),
      ],
    );
  }
}



