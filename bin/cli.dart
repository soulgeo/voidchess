import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:async/async.dart';
import 'package:voidchess/engine/board.dart';
import 'package:voidchess/engine/gameloop.dart';
import 'package:voidchess/engine/gamestate.dart';
import 'package:voidchess/engine/types.dart';

String _pieceLabel(Piece? piece) {
  if (piece == null) return '..';

  final side = piece.player == Player.white ? 'w' : 'b';
  final letter = switch (piece.type) {
    PieceType.pawn => 'p',
    PieceType.knight => 'N',
    PieceType.bishop => 'B',
    PieceType.rook => 'R',
    PieceType.queen => 'Q',
    PieceType.king => 'K',
  };

  return '$side$letter';
}

void printBoard(Board board) {
  final buffer = StringBuffer();
  buffer.writeln('   a  b  c  d  e  f  g  h');

  for (var row = 0; row < 8; row++) {
    final rank = 8 - row;
    buffer.write('$rank ');

    for (var col = 0; col < 8; col++) {
      buffer.write('${_pieceLabel(board.grid[row][col])} ');
    }

    buffer.writeln('$rank');
  }

  buffer.writeln('   a  b  c  d  e  f  g  h');
  print(buffer.toString());
}

final _uciRegex = RegExp(
  r'^([a-h][1-8])[-\s]?([a-h][1-8])(?:=?([qrbnQRBN]))?[+#]?$',
);
final _castlingRegex = RegExp(
  r'^(O-O(?:-O)?|o-o(?:-o)?|0-0(?:-0)?)[+#]?$',
);
final _pawnSanRegex = RegExp(
  r'^(?:([a-h])x)?([a-h][1-8])(?:=?([qrbnQRBN]))?(?:\s*e\.p\.)?[+#]?$',
);
final _pieceSanRegex = RegExp(
  r'^([KQRBN])([a-h])?([1-8])?(x)?([a-h][1-8])[+#]?$',
);

PieceType? _parsePieceLetter(String letter) {
  return switch (letter) {
    'K' => PieceType.king,
    'Q' => PieceType.queen,
    'R' => PieceType.rook,
    'B' => PieceType.bishop,
    'N' => PieceType.knight,
    _ => null,
  };
}

PieceType? _parsePromotionPiece(String letter) {
  return switch (letter.toLowerCase()) {
    'q' => PieceType.queen,
    'r' => PieceType.rook,
    'b' => PieceType.bishop,
    'n' => PieceType.knight,
    _ => null,
  };
}

/// Parses a chess move in UCI/coordinate (e.g. "e2e4", "e7e8q") or SAN
/// (e.g. "e4", "Nf3", "exd5", "O-O", "e8=Q") notation into a [Move].
///
/// Returns `null` if [input] cannot be parsed into a valid/unambiguous [Move].
Move? parseMove(String input, GameState state, Player player) {
  final trimmed = input.trim();
  if (trimmed.isEmpty) return null;

  // 1. UCI / coordinate notation (e.g. "e2e4", "e2-e4", "e7e8q", "e7e8=Q")
  final uciMatch = _uciRegex.firstMatch(trimmed);
  if (uciMatch != null) {
    final startSquare = uciMatch.group(1)!;
    final endSquare = uciMatch.group(2)!;
    final promoChar = uciMatch.group(3);

    final piece = state.board[startSquare];
    if (piece == null || piece.player != player) return null;

    final promoRank = player == Player.white ? '8' : '1';
    final isPromotionSquare =
        piece.type == PieceType.pawn && endSquare[1] == promoRank;

    if (promoChar != null) {
      if (!isPromotionSquare) return null;
      final promoType = _parsePromotionPiece(promoChar);
      if (promoType == null) return null;
      return Move.promotion(startSquare, endSquare, promoType);
    }

    if (isPromotionSquare) return null;
    return Move(piece.type, startSquare, endSquare);
  }

  // 2. Castling in SAN (e.g. "O-O", "O-O-O", "0-0", "0-0-0")
  final castleMatch = _castlingRegex.firstMatch(trimmed);
  if (castleMatch != null) {
    final castleStr = castleMatch.group(1)!.toUpperCase().replaceAll('0', 'O');
    final rank = player == Player.white ? '1' : '8';
    final endFile = castleStr == 'O-O' ? 'g' : 'c';
    return Move(PieceType.king, 'e$rank', '$endFile$rank');
  }

  // 3. Pawn moves in SAN (e.g. "e4", "exd5", "e8=Q", "axb8=N+")
  final pawnMatch = _pawnSanRegex.firstMatch(trimmed);
  if (pawnMatch != null) {
    final disambigFile = pawnMatch.group(1);
    final endSquare = pawnMatch.group(2)!;
    final promoChar = pawnMatch.group(3);
    final promoType = promoChar != null ? _parsePromotionPiece(promoChar) : null;
    final isCaptureNotation = disambigFile != null;

    final matches = state.legalMoves.where((m) {
      if (m.type != PieceType.pawn) return false;
      if (state.board[m.startSquare]?.player != player) return false;
      if (m.endSquare != endSquare) return false;
      if (m.promotingType != promoType) return false;
      if (isCaptureNotation) {
        return m.startSquare[0] == disambigFile &&
            m.startSquare[0] != m.endSquare[0];
      } else {
        return m.startSquare[0] == m.endSquare[0];
      }
    }).toList();

    return matches.length == 1 ? matches.first : null;
  }

  // 4. Piece moves in SAN (e.g. "Nf3", "Bxc6", "Nbd2", "R1a3", "Qh4xe1+")
  final pieceMatch = _pieceSanRegex.firstMatch(trimmed);
  if (pieceMatch != null) {
    final pieceType = _parsePieceLetter(pieceMatch.group(1)!);
    if (pieceType == null) return null;
    final disambigFile = pieceMatch.group(2);
    final disambigRank = pieceMatch.group(3);
    final hasCapture = pieceMatch.group(4) != null;
    final endSquare = pieceMatch.group(5)!;

    if (hasCapture && state.board[endSquare] == null) return null;

    final matches = state.legalMoves.where((m) {
      if (m.type != pieceType) return false;
      if (state.board[m.startSquare]?.player != player) return false;
      if (m.endSquare != endSquare) return false;
      if (disambigFile != null && m.startSquare[0] != disambigFile) {
        return false;
      }
      if (disambigRank != null && m.startSquare[1] != disambigRank) {
        return false;
      }
      return true;
    }).toList();

    return matches.length == 1 ? matches.first : null;
  }

  return null;
}

MoveProvider createStdinMoveProvider({
  required Move? Function(String input, GameState state, Player player) parseMove,
  Stream<List<int>>? inputStream,
}) {
  final lines = (inputStream ?? stdin)
      .transform(utf8.decoder)
      .transform(const LineSplitter());
  final lineQueue = StreamQueue<String>(lines);

  return (GameState state, Player currentPlayer) async {
    while (true) {
      stdout.write('Player $currentPlayer > ');

      if (!await lineQueue.hasNext) {
        // stdin closed (e.g. EOF)
        throw StateError('Standard input closed before a move was entered.');
      }

      final rawLine = (await lineQueue.next).trim();
      if (rawLine.isEmpty) {
        print('Please enter a move.');
        continue;
      }

      final move = parseMove(rawLine, state, currentPlayer);
      if (move == null) {
        print('Invalid move format: "$rawLine". Try again.');
        continue;
      }

      if (!state.legalMoves.contains(move)) {
        print('Illegal move: "$rawLine". Try again.');
        continue;
      }

      return move;
    }
  };
}

void main() async {
  final getNextMove = createStdinMoveProvider(
    parseMove: parseMove,
  );

  final game = GameLoop(
      getNextMove: getNextMove,
      onMove: (state, _) => printBoard(state.board),
      timeControlMinutes: 0
    );
    printBoard(game.gamestate.board); // initial position
    await game.run();

  print('Game over! Winner: ${game.winner}');
}
