import 'package:flutter/material.dart';
import 'package:voidchess/print_piece.dart';
import 'package:voidchess/define_piece.dart';

class PrintCapturedPieces extends StatelessWidget {
  final String color; //white or black
  final Map<String,List<Piece>> capturedPieces;

  const PrintCapturedPieces({
    super.key, 
    required this.color,
    required this.capturedPieces
    });
  
  double widthFactorFor(String type) {
    switch(type) {
      case 'pawn':
        return 0.4; 
      case 'queen' || 'king':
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
          child: PrintPiece(type: piece.type, color: piece.color, width: 22, height: 22)
        ),
      ],
    );
  }
}



