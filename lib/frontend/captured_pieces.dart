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

  int _sumPoints(Player targetPlayer) {
    final pieces = capturedPieces[targetPlayer] ?? const [];
    int total = 0;
    for (final piece in pieces) {
      total += piece.type.points;
    }
    return total;
  }

  int _comparePieces(Piece a, Piece b) {
    final int pointDiff = a.type.points.compareTo(b.type.points);

    if (pointDiff != 0) {
      return pointDiff;
    } 
    else {
      return a.type.index.compareTo(b.type.index); //sort knights first and then bishops
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final sortedCapturedPieces = List<Piece>.from(capturedPieces[player] ?? const []) ..sort(_comparePieces);
    final int pointAdvantage = _sumPoints(player) - _sumPoints(player*-1);

    return Container(
      constraints: BoxConstraints(minHeight: 23),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final piece in sortedCapturedPieces) 
          Align(
            widthFactor: widthFactorFor(piece.type),
            child: PrintedPiece(piece: piece, width: 20, height: 20)
          ),
          if (pointAdvantage > 0) ...[
            const SizedBox(width: 3, height: 20,),
            Text(
              '+$pointAdvantage',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: 'monospace',
                color: Color.fromARGB(200, 0, 8, 34),
              ),
            ),
          ],
        ],
      ),
    );
  }
}



