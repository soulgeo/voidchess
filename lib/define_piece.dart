class Piece {
  final String type;  // e.g., 'king', 'queen', 'rook'
  final String color; // 'white' or 'black'

  const Piece({required this.type, required this.color});
}

const bR = Piece(type: 'rook', color: 'black');
const bN = Piece(type: 'knight', color: 'black');
const bB = Piece(type: 'bishop', color: 'black');
const bQ = Piece(type: 'queen', color: 'black');
const bK = Piece(type: 'king', color: 'black');
const bp = Piece(type: 'pawn', color: 'black');

// White pieces
const wR = Piece(type: 'rook', color: 'white');
const wN = Piece(type: 'knight', color: 'white');
const wB = Piece(type: 'bishop', color: 'white');
const wQ = Piece(type: 'queen', color: 'white');
const wK = Piece(type: 'king', color: 'white');
const wp = Piece(type: 'pawn', color: 'white');