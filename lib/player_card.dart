import 'package:flutter/material.dart';
import 'get_captured_pieces.dart';
import 'print_captured_pieces.dart';
import 'package:gap/gap.dart';

class PlayerCard extends StatelessWidget {
  const PlayerCard ({
    super.key,
    required this.playerName,
    required this.playerColor,
    required this.turnP1,
  });
  
  final String playerName;
  final String playerColor;
  final bool turnP1;

@override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 14.0),
      child: Container(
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
              flex:3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding( 
                    padding: EdgeInsetsGeometry.only(top: 10),      
                      child: Text(
                      playerName,
                      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color.fromARGB(212, 0, 8, 34)),
                      ),
                    ),
                  PrintCapturedPieces(color: playerColor == 'white' ? 'black' : 'white', capturedPieces: capturedPieces.pieces ),
                  Gap(5),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: Padding(
                padding: EdgeInsetsGeometry.only(right: 4),
                child: Align(
                  alignment: Alignment.centerRight, //prevents jittering when numbers change
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 10),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 207, 235, 253),
                      border:BoxBorder.all(color:const Color.fromARGB(212, 0, 8, 34), width: 2.0),
                      borderRadius: BorderRadius.circular(8.0)
                    ),

                      child: Text(
                      "5:00", // Placeholder for the timer
                      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold,color: Color.fromARGB(212, 0, 8, 34)),

                    ),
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