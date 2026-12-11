import 'package:flutter/material.dart';
import 'package:voidchess/frontend/player_clock.dart';
import 'captured_pieces.dart';
import 'package:gap/gap.dart';
import '../engine/types.dart';

class PlayerCard extends StatelessWidget {
  const PlayerCard ({
    super.key,
    required this.playerName,
    required this.playerColor,
    required this.remainingMs,
    required this.clockIsActive,
    required this.capturedPieces,
  });
  
  final String playerName;
  final Player playerColor;
  final int Function() remainingMs;
  final bool clockIsActive;
  final Map<Player,List<Piece>> capturedPieces;

@override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 14.0),
      child: Container(
        // constraints: BoxConstraints(minHeight: 80),
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        decoration: BoxDecoration(
          color: const Color.fromARGB(172, 127, 166, 213), 
          borderRadius: BorderRadius.circular(15.0),   
          border: Border.all(
            color: const Color.fromARGB(212, 0, 8, 34), 
            width: 5.0,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex:4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(3),
                  Align (   
                    alignment: Alignment.topLeft, 
                    heightFactor: 0.85,
                    child: Text(
                      playerName,
                      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color.fromARGB(212, 0, 8, 34)),
                    ),
                  ),
                  CapturedPieces(player: playerColor , capturedPieces: capturedPieces ),
                  Gap(3),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: EdgeInsets.only(right: 2),
                child: Align(
                  alignment: Alignment.centerRight, //prevents jittering when numbers change
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
                    decoration: BoxDecoration(
                      color: clockIsActive ? const Color.fromARGB(255, 198, 223, 255) : const Color.fromARGB(120, 155, 155, 155),
                      border: Border.all(color:const Color.fromARGB(212, 0, 8, 34), width: 2.0),
                      borderRadius: BorderRadius.circular(8.0)
                    ),
                    child: PlayerClock(remainingMs: remainingMs, clockIsActive: clockIsActive,),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}