import 'package:flutter/material.dart';
import 'package:voidchess/frontend/handle_move_request.dart';
import 'printed_piece.dart';
import 'get_board_state.dart';
import '../engine/types.dart';
import 'player_card.dart';
import 'is_piece_selected.dart';

class GameView extends StatefulWidget {

  const GameView({
    super.key,
    required this.data,
    required this.timeControl,
    });

  final String data;
  final int timeControl;

  @override
  State<GameView> createState() => _GameViewState();
}

class _GameViewState extends State<GameView> {

  late String player1Color, player2Color;
  int? selectedRow, selectedCol;
  late Board activeBoard;
  late Player turnPlayer;

  @override
  void initState() {
    super.initState();
    turnPlayer = Player.white;
    selectedRow = null;
    selectedCol = null;
    activeBoard = Board();
  } 
  
  void handleSquareTap(Piece? currentPiece, int row, int col) {
  setState(() {
    if (selectedRow == null || selectedRow == null) {
      if (pieceIsSelected(currentPiece, turnPlayer)) {
        selectedRow = row;
        selectedCol = col;
      }
    } else {
      handleMoveRequest(selectedRow!, selectedCol!, row, col, activeBoard.grid[selectedRow!][selectedCol!]);
    }
  });
}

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
                  
                  // Determine light or dark square
                  bool isLight = (row + col) % 2 == 0;
                  final bool isSelected = (selectedRow == row && selectedCol == col);

                  final Color baseColor = isLight ? const Color.fromARGB(255, 229, 235, 237) : const Color.fromARGB(255, 15, 15, 15);
                  final Color squareColor = isSelected ? const Color.fromARGB(172, 127, 166, 213).withValues(alpha: 0.8) : baseColor;

                  Piece? currentPiece =  activeBoard.grid[row][col];
                  return GestureDetector (
                    onTap:() {
                      setState (() {
                        handleSquareTap(currentPiece, row, col);
                      });
                    },
                    child: Container(
                      color: squareColor,
                      // Here is where you can later check if a piece sits on this square
                      child: Center(
                        child: currentPiece != null ? PrintedPiece(
                          piece: currentPiece,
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
