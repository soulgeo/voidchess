import 'package:flutter/material.dart';
import 'print_piece.dart';
import 'define_piece.dart';
import 'get_board_state.dart';
import 'print_captured_pieces.dart';

class GameView extends StatelessWidget {

  const GameView({
    super.key,
    required this.data,
    });
  final String data;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 4, 35, 66),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0,),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 9.0),
              height: 80.0,
              width: 350.0,
              decoration: BoxDecoration(
                color: const Color.fromARGB(172, 127, 166, 213), 
                borderRadius: BorderRadius.circular(15.0),   
                border: Border.all(
                  color: const Color.fromARGB(212, 0, 8, 34), 
                  width: 5.0,
                ),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Text(
                        "Player1",
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color.fromARGB(212, 0, 8, 34)),
                        ),
                        Text(
                        "5:00", // Placeholder for the timer
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold,color: Color.fromARGB(212, 0, 8, 34)),
                        ),
                      ],
                    ),
                  ),
                PrintCapturedPieces(color: 'black'),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24.0),
            child: AspectRatio(
              aspectRatio: 1.0, 
              child: GridView.count(
                padding: EdgeInsets.zero, // Remove padding around the grid edo paizo mpala gia to board wrapper
                crossAxisCount: 8,
                physics: const NeverScrollableScrollPhysics(),
                children: List.generate(64, (index) {
                // Calculate row and column from index (0 to 63)
                  int row = index ~/ 8;
                  int col = index % 8;
                  
                  // Determine light or dark square
                  bool isLight = (row + col) % 2 == 0;
                  
                  Piece? currentPiece =  activeBoard.grid[row][col];

                  return Container(
                    color: isLight ? const Color.fromARGB(255, 207, 207, 207) : const Color.fromARGB(255, 15, 15, 15),
                    // Here is where you can later check if a piece sits on this square
                    child: Center(
                      child: currentPiece != null ? PrintPiece(
                      type: currentPiece.type,
                      color: currentPiece.color,
                      width: 45,
                      height: 45,
                      ) 
                      : null,    
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}