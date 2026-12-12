enum Player {
  white(1),
  black(-1);

  final int unit;
  const Player(this.unit);

  Player operator *(int multiplier) {
    final resultValue = unit * multiplier;
    
    return Player.values.firstWhere(
      (e) => e.unit == resultValue,
      orElse: () => throw ArgumentError('No enum matches that value.'),
    );
  }
}

enum PieceType { pawn, knight, bishop, rook, queen, king }

//used in capturedPieces
extension PiecePoints on PieceType { 
  int get points {
    switch (this) {
      case PieceType.pawn:
        return 1;
      case PieceType.knight:
      case PieceType.bishop:
        return 3;
      case PieceType.rook:
        return 5;
      case PieceType.queen:
        return 9;
      case PieceType.king:
        return 0;
    }
  }
}

class Piece {
  final Player player;
  final PieceType type;

  const Piece(this.player, this.type);

  @override //used in frontend/printed_piece
  String toString() { 
    final colorPrefix = switch (player) {
      Player.white => 'w',
      Player.black => 'b',
    };

    final pieceCode = switch (type) {
      PieceType.pawn => 'p',
      PieceType.rook => 'R',
      PieceType.knight => 'N',
      PieceType.bishop => 'B',
      PieceType.queen => 'Q',
      PieceType.king => 'K',
    };

    return '$colorPrefix$pieceCode';
  }
}

const wp = Piece(Player.white, PieceType.pawn);
const wR = Piece(Player.white, PieceType.rook);
const wN = Piece(Player.white, PieceType.knight);
const wB = Piece(Player.white, PieceType.bishop);
const wQ = Piece(Player.white, PieceType.queen);
const wK = Piece(Player.white, PieceType.king);

const bp = Piece(Player.black, PieceType.pawn);
const bR = Piece(Player.black, PieceType.rook);
const bN = Piece(Player.black, PieceType.knight);
const bB = Piece(Player.black, PieceType.bishop);
const bQ = Piece(Player.black, PieceType.queen);
const bK = Piece(Player.black, PieceType.king);

const pieces = { //used in printedPiece
  Player.white: {
    PieceType.pawn: wp,
    PieceType.rook: wR,
    PieceType.knight: wN,
    PieceType.bishop: wB,
    PieceType.queen: wQ,
    PieceType.king: wK,
  },
  Player.black: {
    PieceType.pawn: bp,
    PieceType.rook: bR,
    PieceType.knight: bN,
    PieceType.bishop: bB,
    PieceType.queen: bQ,
    PieceType.king: bK,
  },
};

class Move {
  final PieceType type;
  final String startSquare;
  final String endSquare;
  final PieceType? promotingType;
  final PieceType? capturedType;
  final bool isEnPassant;

  //Move Constructors
  const Move (
    this.type, 
    this.startSquare, 
    this.endSquare
    ) : promotingType = null, capturedType = null, isEnPassant = false;

  const Move.capture (
    this.type, 
    this.startSquare, 
    this.endSquare, 
    this.capturedType
    ) : promotingType = null, isEnPassant = false; 

  const Move.promotion (
    this.startSquare, 
    this.endSquare, 
    this.promotingType
    ) : type = PieceType.pawn, capturedType = null, isEnPassant = false;

  const Move.captureAndPromote (
    this.startSquare, 
    this.endSquare, 
    this.capturedType, 
    this.promotingType
    ) : type = PieceType.pawn, isEnPassant = false;

  const Move.enPassant (
    this.startSquare, 
    this.endSquare
    ) : isEnPassant = true, type = PieceType.pawn, capturedType = PieceType.pawn, promotingType = null;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Move &&
          runtimeType == other.runtimeType &&
          type == other.type &&
          startSquare == other.startSquare &&
          endSquare == other.endSquare;

  @override
  int get hashCode => Object.hash(type, startSquare, endSquare, promotingType);

  @override
  String toString() => 'Move($type, $startSquare, $endSquare, $promotingType)';
}
