import 'package:flutter/material.dart';
import 'print_piece.dart';
import 'get_board_state.dart';

class GameView extends StatelessWidget {

  const GameView({
    super.key,
    required this.data,
    });
  final String data;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: AspectRatio(
              aspectRatio: 1.0, 
              child: GridView.count(
                padding: EdgeInsets.zero, // Remove padding around the grid edo paizo mpala gia to coordinate wrapper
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
                    color: isLight ? Colors.brown[200] : Colors.brown[800],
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