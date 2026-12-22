import 'package:flutter/material.dart';
import '../engine/types.dart';
import 'player_card.dart';
import '../engine/gameloop.dart';
import 'dart:async';
import 'chessboard.dart';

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
        });
      },
      timeControlMinutes: widget.timeControlMinutes,
    );

    // Launch the game loop without blocking initState
    unawaited(_gameLoop.run());
  }

  void _handleMoveSelected(Move move) {
    if (_moveCompleter != null && !_moveCompleter!.isCompleted) {
      _moveCompleter!.complete(move);
    }
  }

  @override
  void initState() {
    super.initState();
    capturedPieces = {Player.white:[],Player.black:[]};
    highlightedSquares = [];
    _initGameLoop();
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
            Chessboard(
              board: _gameLoop.gamestate.board,
              legalMoves: _gameLoop.gamestate.legalMoves,
              turnPlayer: _gameLoop.gamestate.turnPlayer,
              highlightedSquares: List<String>.from(highlightedSquares),
              onMoveSelected: _handleMoveSelected,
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
