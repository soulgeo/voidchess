import 'package:flutter/material.dart';
import 'printed_piece.dart';
import '../engine/types.dart';
import 'player_card.dart';
import 'rowcol_to_filerank.dart';
import '../engine/gameloop.dart';
import 'dart:async';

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

  late final GameLoop _gameLoop;
  Completer<Move>? _moveCompleter;
  //late String player1Color, player2Color;
  late int selectedRow, selectedCol; 
  late bool selectionIsActive;
  late Player turnPlayer;

  void _initGameLoop() {
    _gameLoop = GameLoop(
      getNextMove: (gamestate, currentPlayer) {
        // Create a new Completer for the current turn
        _moveCompleter = Completer<Move>();
        return _moveCompleter!.future;
      },
      onMove: (gamestate, move) {
        if (!mounted) return;
        setState(() {
          // Re-render board and reset UI selection states
          selectedRow = -1;
          selectedCol = -1;
          selectionIsActive = false;
        });
      },
    );

    // Launch the game loop without blocking initState
    unawaited(_gameLoop.run());
  }

  @override
  void initState() {
    super.initState();
    selectedRow = -1;
    selectedCol = -1;
    selectionIsActive = false;
    _initGameLoop();
  } 
  
  void handleSquareTap(Piece? currentPiece, int row, int col) {
    turnPlayer = _gameLoop.gamestate.turnPlayer;
    final legalMoves = _gameLoop.gamestate.legalMoves;

    setState(() {
      if (!selectionIsActive) {
        if (currentPiece != null && currentPiece.player == turnPlayer) {
          selectedRow = row;
          selectedCol = col;
          selectionIsActive = true;
        }
      } else {
        final Piece selectedPiece = _gameLoop.gamestate.board.grid[selectedRow][selectedCol]!;
        final String startSquare = rowColToFileRank(selectedRow, selectedCol);
        final String endSquare = rowColToFileRank(row, col);
        
        final candidateMove = Move(selectedPiece.type, startSquare, endSquare);
        final matchingMoves = legalMoves.where((m) => m == candidateMove).toList();

        if (matchingMoves.isNotEmpty) {
          final bool needsPromotion = matchingMoves.any((m) => m.promotingType != null);
          if (needsPromotion) {
            // Prompt user for PieceType (queen, rook, bishop, knight) and build:
            // Move.promotion(startSquare, endSquare, chosenType)
            // Defaulting to Queen promotion to keep it playable for now
            final queenPromotionMove = Move.promotion(startSquare, endSquare, PieceType.queen);
            if (_moveCompleter != null && !_moveCompleter!.isCompleted) {
              _moveCompleter!.complete(queenPromotionMove);
            }
          } else if (_moveCompleter != null && !_moveCompleter!.isCompleted) {
            _moveCompleter!.complete(candidateMove);
          }
        } else if (currentPiece != null && currentPiece.player == turnPlayer) {
          selectedRow = row;
          selectedCol = col;
          selectionIsActive = true;
        } else {
          selectedRow = -1;
          selectedCol = -1;
          selectionIsActive = false;
        }
      }
    });  
  }

  @override
  void dispose() {
    if (_moveCompleter != null && !_moveCompleter!.isCompleted) {
      _moveCompleter!.completeError('GameView disposed');
    }
    super.dispose();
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

                  Piece? currentPiece =  _gameLoop.gamestate.board.grid[row][col];
                  return GestureDetector (
                    onTap:() => handleSquareTap(currentPiece, row, col),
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
