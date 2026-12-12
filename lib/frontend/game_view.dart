import 'package:flutter/material.dart';
import 'printed_piece.dart';
import '../engine/types.dart';
import 'player_card.dart';
import 'rowcol_to_filerank.dart';
import '../engine/gameloop.dart';
import 'dart:async';
import 'move_indicator.dart';

class GameView extends StatefulWidget {

  const GameView({
    super.key,
    required this.data,
    required this.timeControlMinutes,
    this.increment = 0,
    });

  final String data;
  final int timeControlMinutes;
  final int increment;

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
  late List<Move> selectedMoves;
  late Map<Player,List<Piece>> capturedPieces;
  late List<String> highlightedSquares;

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
          // Update captured pieces list for each player
          if (move.capturedType != null) {
            final Player capturingPlayer = gamestate.turnPlayer*-1; //previous turn player
            capturedPieces[capturingPlayer]?.add(Piece(capturingPlayer*-1, move.capturedType!),);
          } 
          // Last move highlight on board
          highlightedSquares.clear();
          highlightedSquares.addAll([move.startSquare, move.endSquare]);
          // Reset selection state
          selectedRow = -1;
          selectedCol = -1;
          selectedMoves = [];
          selectionIsActive = false;
        });
      },
      timeControlMinutes: widget.timeControlMinutes,
    );

    // Launch the game loop without blocking initState
    unawaited(_gameLoop.run());
  }

  void _selectSquare(int row, int col, List<Move> legalMoves) {
    selectedRow = row;
    selectedCol = col;
    selectedMoves = legalMoves
        .where((m) => m.startSquare == rowColToFileRank(row, col))
        .toList();
    selectionIsActive = true;
  }

  void _resetSelection() {
    selectedRow = -1;
    selectedCol = -1;
    selectedMoves = [];
    selectionIsActive = false;
  }

  void _completeMove(Move move) {
    if (_moveCompleter != null && !_moveCompleter!.isCompleted) {
      _moveCompleter!.complete(move);
    }
  }

  @override
  void initState() {
    super.initState();
    _resetSelection();
    capturedPieces = {Player.white:[],Player.black:[]};
    highlightedSquares = [];
    _initGameLoop();
  } 

  void handleSquareTap(Piece? currentPiece, int row, int col) {
    turnPlayer = _gameLoop.gamestate.turnPlayer;
    final legalMoves = _gameLoop.gamestate.legalMoves;

    setState(() {
      if (!selectionIsActive) {
        if (currentPiece != null && currentPiece.player == turnPlayer) {
          _selectSquare(row, col, legalMoves);
        }
        return;
      } 
      else {
        final String startSquare = rowColToFileRank(selectedRow, selectedCol);
        final String endSquare = rowColToFileRank(row, col);
        final Piece? targetPiece = _gameLoop.gamestate.board[endSquare];

        final matchingMoves = legalMoves
        .where((m) => m.startSquare == startSquare && m.endSquare == endSquare)
        .toList();

        if (matchingMoves.isNotEmpty) {
          final bool needsPromotion = matchingMoves.any((m) => m.promotingType != null);
          if (needsPromotion) {
            // Prompt user for PieceType (queen, rook, bishop, knight) and build:
            // Move.promotion(startSquare, endSquare, chosenType)
            // Defaulting to Queen promotion to keep it playable for now
            final Move queenPromotionMove = targetPiece != null && targetPiece.player != turnPlayer
            ? Move.captureAndPromote(startSquare, endSquare, targetPiece.type, PieceType.queen)
            : Move.promotion(startSquare, endSquare, PieceType.queen);
            _completeMove(queenPromotionMove);
          }
          else {
            _completeMove(matchingMoves.first);
          }
        } 
        else if (currentPiece != null && currentPiece.player == turnPlayer) {
          _selectSquare(row, col, legalMoves);
        } 
        else {
          _resetSelection();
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
      appBar: AppBar(
        backgroundColor: Colors.black.withValues(alpha: 0.35),
        elevation: 0,
        iconTheme: IconThemeData(color: Color.fromARGB(255, 237, 245, 254)),
        title: Text (
          "Local Game (${widget.timeControlMinutes}+${widget.increment})",
          style: const TextStyle(
            color: Color.fromARGB(255, 237, 245, 254),
            fontWeight: FontWeight.bold
          )
        )
      ),
      extendBodyBehindAppBar: true,
      backgroundColor: const Color.fromARGB(255, 4, 35, 66),
      body: SafeArea(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PlayerCard (
              playerName: 'Player2', 
              playerColor: Player.black, 
              remainingMs: () => _gameLoop.clockFor(Player.black).remainingMilliseconds, 
              clockIsActive: _gameLoop.clockFor(Player.black).isRunning,
              capturedPieces: capturedPieces,
            ),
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
                    final String currentSquare = rowColToFileRank(row, col);
                    
                    // Determine light or dark square
                    bool isLight = (row + col) % 2 == 0;

                    final bool isSelected = (selectedRow == row && selectedCol == col);
                    final Color squareColor = isLight ? const Color.fromARGB(255, 229, 235, 237) : const Color.fromARGB(255, 0, 68, 127);
                    final Color? lastMoveTint = highlightedSquares.contains(currentSquare) 
                    ? const Color.fromARGB(255, 216, 198, 125).withValues(alpha: 0.7) : null ;
                    final Color? selectionTint = isSelected ? const Color.fromARGB(255, 142, 191, 255).withValues(alpha: 0.6) : null;
                    

                    Piece? currentPiece =  _gameLoop.gamestate.board.grid[row][col];
                    
                    final List<Move?> moveToCurrentSquare = selectionIsActive 
                      ? selectedMoves.where((m) => m.endSquare == currentSquare).toList() 
                      : const <Move>[];

                    final Move? targetMove = moveToCurrentSquare.firstOrNull; //filter out promotion same square moves
                    
                    return GestureDetector (
                      onTap:() => handleSquareTap(currentPiece, row, col),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Container(color: squareColor),
                          if (lastMoveTint != null)
                            Positioned.fill(
                              child: IgnorePointer(
                                child: Container(color: lastMoveTint),
                              ),
                            ),
                          if (selectionTint != null)
                            Positioned.fill(
                              child: IgnorePointer(
                                child: Container(color: selectionTint),
                              ),
                            ),
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              if (targetMove != null)
                                MoveIndicator(isCapture: targetMove.capturedType != null,),
                              if (currentPiece != null) 
                                PrintedPiece(
                                  piece: currentPiece,
                                  width: 40,
                                  height: 40,
                                ),   
                            ], 
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ),
            PlayerCard (
              playerName: 'Player1', 
              playerColor: Player.white, 
              remainingMs: () => _gameLoop.clockFor(Player.white).remainingMilliseconds, 
              clockIsActive: _gameLoop.clockFor(Player.white).isRunning,
              capturedPieces: capturedPieces,
            ),
          ],
        ),
      ),
    );
  }
}
