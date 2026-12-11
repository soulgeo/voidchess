import 'package:flutter/material.dart';
import 'printed_piece.dart';
import '../engine/types.dart';

class CapturedPieces extends StatelessWidget {
  final Player player; //white or black
  final Map<Player,List<Piece>> capturedPieces;

  const CapturedPieces({
    super.key, 
    required this.player,
    required this.capturedPieces,
    });
  
  double widthFactorFor(PieceType type) {
    switch(type) {
      case PieceType.pawn:
        return 0.45; 
      case PieceType.queen || PieceType.king:
        return 0.8;
      default:
        return 0.7;
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final coloredCapturedPieces = capturedPieces[player] ?? const <Piece>[];

    return Container(
      constraints: BoxConstraints(minHeight: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final piece in coloredCapturedPieces) 
          Align(
            widthFactor: widthFactorFor(piece.type),
            child: PrintedPiece(piece: piece, width: 20, height: 20)
          ),
        ],
      ),
    );
  }
}



