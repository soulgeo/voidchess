import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../engine/types.dart';

class PrintedPiece extends StatelessWidget {
  final Piece piece;  
  final double? width;
  final double? height;
  final BoxFit? fit;

  const PrintedPiece({
    super.key,
    required this.piece,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
  });

  // Helper method to build the asset path
  String _getAssetPath() {
  
    // Build the path: assets/pieces/papercut/$colorPrefix$pieceLetter.svg
    return 'assets/pieces/papercut/$piece.svg';
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: SvgPicture.asset(
        _getAssetPath(),
        fit: fit ?? BoxFit.contain,
      ),
    );
  }
}