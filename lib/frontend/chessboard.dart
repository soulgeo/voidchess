import 'package:flutter/material.dart';
import '../engine/types.dart';
import '../engine/board.dart';
import 'rowcol_to_filerank.dart';
import 'move_indicator.dart';
import 'piece.dart';



class Chessboard extends StatefulWidget {

  final Board board;
  final List<Move> legalMoves;
  final Player turnPlayer;
  final List<String> highlightedSquares;
  final ValueChanged<Move> onMoveSelected;

  const Chessboard ({
    super.key,
    required this.board,
    required this.legalMoves,
    required this.turnPlayer,
    required this.highlightedSquares,
    required this.onMoveSelected,
  });

  @override
  State<Chessboard> createState() => _ChessboardState();
}

class _ChessboardState extends State<Chessboard> {
  late int _selectedRow;
  late int _selectedCol;
  late List<Move> _selectedMoves;
  late bool _selectionIsActive;
  
  @override
  void initState() {
    super.initState();
    _selectedRow = -1;
    _selectedCol = -1;
    _selectedMoves = [];
    _selectionIsActive = false;
  }

  @override
  void didUpdateWidget(covariant Chessboard oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Clear selection if the turn changed or board state updated from a move
    if (oldWidget.turnPlayer != widget.turnPlayer ||
        oldWidget.highlightedSquares != widget.highlightedSquares) {
      _clearSelection();
    }
  }

  void _selectSquare(int row, int col, List<Move> legalMoves) {
    _selectedRow = row;
    _selectedCol = col;
    _selectedMoves = legalMoves
        .where((m) => m.startSquare == rowColToFileRank(row, col))
        .toList();
    _selectionIsActive = true;
  }

  void _clearSelection() {
    _selectedRow = -1;
    _selectedCol = -1;
    _selectedMoves = [];
    _selectionIsActive = false;
  }

  void handleSquareTap(Piece? currentPiece, int row, int col) {
    final legalMoves = widget.legalMoves;
    final turnPlayer = widget.turnPlayer;
    setState(() {
      if (!_selectionIsActive) {
        if (currentPiece != null && currentPiece.player == turnPlayer) {
          _selectSquare(row, col, legalMoves);
        }
        return;
      } 
      else {
        final String startSquare = rowColToFileRank(_selectedRow, _selectedCol);
        final String endSquare = rowColToFileRank(row, col);
        final Piece? targetPiece = widget.board[endSquare];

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
            widget.onMoveSelected(queenPromotionMove);
            _clearSelection();
          }
          else {
            widget.onMoveSelected(matchingMoves.first);
            _clearSelection();
          }
        } 
        else if (currentPiece != null && currentPiece.player == turnPlayer) {
          _selectSquare(row, col, legalMoves);
        } 
        else {
          _clearSelection();
        }
      }
    });  
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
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

            final bool isSelected = (_selectedRow == row && _selectedCol == col);
            final Color squareColor = isLight ? const Color.fromARGB(255, 229, 235, 237) : const Color.fromARGB(255, 0, 68, 127);
            final Color? lastMoveTint = widget.highlightedSquares.contains(currentSquare) 
            ? const Color.fromARGB(255, 216, 198, 125).withValues(alpha: 0.65) : null ;
            final Color? selectionTint = isSelected ? const Color.fromARGB(255, 142, 191, 255).withValues(alpha: 0.6) : null;
            
            Piece? currentPiece =  widget.board[currentSquare];
            
            final List<Move?> moveToCurrentSquare = _selectionIsActive 
              ? _selectedMoves.where((m) => m.endSquare == currentSquare).toList() 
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
    );
  }
}