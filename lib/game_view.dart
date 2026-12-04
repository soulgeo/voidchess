import 'package:flutter/material.dart';
import 'print_piece.dart';
import 'get_board_state.dart';
import 'define_piece.dart';
import 'player_card.dart';
import 'handle_square_tap.dart';

class GameView extends StatefulWidget {

  const GameView({
    super.key,
    required this.data,
    required this.initialTurnP1,
    required this.timeControl,
    });

  final String data;
  final bool initialTurnP1;
  final int timeControl;

 

  @override
  State<GameView> createState() => _GameViewState();
}

  class _GameViewState extends State<GameView> {

  late String player1Color, player2Color, activeColor;
  int? selectedIndex;

  @override
  void initState() {
    super.initState();
    widget.initialTurnP1 ? player1Color = 'white' : player1Color = 'black';
    widget.initialTurnP1 ? player2Color = 'black' : player2Color = 'white';
    activeColor = 'white';
    selectedIndex = null;
  } 
  
  // void handleSquareTap(int row, int col) {
  // setState(() {
  //   if (selectedPiece == null) {
  //     selectedPiece = handlePieceSelection(currentPieceAt(row, col), activeColor);
  //   } else {
  //     handleCandidateMove(selectedPiece!, row, col);
  //   }
  // });
//}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 4, 35, 66),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          PlayerCard(playerName: 'Player2', playerColor: 'black', timeControl: widget.timeControl,),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24.0),
            child: AspectRatio(
              aspectRatio: 1.0, 
              child: GridView.count(
                padding: EdgeInsets.zero, // Remove padding around the grid 
                crossAxisCount: 8,
                physics: const NeverScrollableScrollPhysics(),
                children: List.generate(64, (index) {
                // Calculate row and column from index (0 to 63)
                  final int row = index ~/ 8;
                  final int col = index % 8;
                  final currentIndex = row * 8 + col;
                  
                  // Determine light or dark square
                  bool isLight = (row + col) % 2 == 0;
                  final bool isSelected = (selectedIndex == currentIndex);

                  final Color baseColor = isLight ? const Color.fromARGB(255, 229, 235, 237) : const Color.fromARGB(255, 15, 15, 15);
                  final Color squareColor = isSelected ? const Color.fromARGB(172, 127, 166, 213).withValues(alpha: 0.8) : baseColor;

                  Piece ? currentPiece =  activeBoard.grid[row][col];
                  return GestureDetector (
                    onTap:() {
                      setState (() {
                        selectedIndex = handleSquareTap(currentPiece, activeColor, row, col);
                      });
                    },
                    child: Container(
                      color: squareColor,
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
                    ),
                  );
                }),
              ),
            ),
          ),
          PlayerCard(playerName: 'Player1', playerColor: 'white', timeControl: 1,),
        ],
      ),
    );
  }
}
