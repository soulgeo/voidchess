import 'package:flutter/material.dart';
import 'package:voidchess/print_piece.dart';
import 'package:voidchess/get_captured_pieces.dart';

class PrintCapturedPieces extends StatelessWidget {
  final String color; //white or black

  const PrintCapturedPieces({super.key, required this.color});
  
  @override
  Widget build(BuildContext context) {
    final pieces = color == 'white'
        ? capturedPieces.white
        : capturedPieces.black;
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,

      children: [
        for (final piece in pieces) 
        PrintPiece(type: piece.type, color: piece.color, width: 10, height: 20),
      ],
    );
  }
}



