import 'package:flutter/material.dart';
import 'print_piece.dart';
import 'get_board_state.dart';
import 'define_piece.dart';
import 'player_card.dart';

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
  late bool _turnP1;

  @override
  void initState() {
    super.initState();
    _turnP1 = widget.initialTurnP1;
  } 
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 4, 35, 66),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          PlayerCard(playerName: 'Player2', playerColor: 'black', turnP1: _turnP1, timeControl: widget.timeControl,),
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
                  
                  Piece ? currentPiece =  activeBoard.grid[row][col];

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
          PlayerCard(playerName: 'Player1', playerColor: 'white', turnP1: _turnP1, timeControl: 1,),
        ],
      ),
    );
  }
}
