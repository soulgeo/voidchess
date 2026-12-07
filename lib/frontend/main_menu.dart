import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:voidchess/engine/types.dart';
import 'printed_piece.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';


class MainMenu extends StatelessWidget {
  const MainMenu({super.key,});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 198, 223, 255),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset('assets/logos/flutter_logo.svg', width:110, height: 110, semanticsLabel: 'Dart Logo'),
            Gap(40),
            Transform.scale(
              scaleX: 1.0,
              scaleY: 1.6,
              child: Text(
                "VoidChess",
                maxLines: 1,
                style: GoogleFonts.cinzelDecorative(
                  textStyle: Theme.of(context).textTheme.displayLarge,
                  color: Color.fromARGB(255, 0, 47, 112),
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -5,
                  height: 1.0,
                ),
              ),
            ),
            Gap(110),
            TextButton(
              style: ButtonStyle(
                side: WidgetStateProperty.all<BorderSide>(BorderSide(color: Color.fromARGB(255, 11, 26, 80).withValues(alpha: 0.4), width: 5.0)),
                fixedSize: WidgetStateProperty.all<Size>(const Size(210, 60)),
                foregroundColor: WidgetStateProperty.all<Color>(const Color.fromARGB(255, 220, 235, 250)),
                backgroundColor: WidgetStateProperty.all<Color>(const Color.fromARGB(255, 18, 65, 136)),
                overlayColor: WidgetStateProperty.resolveWith<Color?>(
                  (Set<WidgetState> states) {
                    if (states.contains(WidgetState.hovered)) {                   
                      return const Color.fromARGB(255, 248, 251, 255).withValues(alpha: 0.12);
                    }
                    if (states.contains(WidgetState.focused) || states.contains(WidgetState.pressed)) {
                      return const Color.fromARGB(255, 32, 117, 246).withValues(alpha: 0.12);
                    }
                    return null; 
                  },
                ),
              ),
              onPressed: () {
                Navigator.of(context).pushNamed(
                  '/game_view',
                  arguments: (data: 'Hello there from the first page!', timeControlMinutes: 5) //5mins
                );
              },
              child: Text(
                'Play',
                style: TextStyle(
                  fontSize: 22,  
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Gap(65),
            TextButton(
              style: ButtonStyle(
                side: WidgetStateProperty.all<BorderSide>(BorderSide(color: Color.fromARGB(255, 11, 26, 80).withValues(alpha: 0.4), width: 5.0)),
                fixedSize: WidgetStateProperty.all<Size>(const Size(210, 60)),
                foregroundColor: WidgetStateProperty.all<Color>(const Color.fromARGB(255, 220, 235, 250)),
                backgroundColor: WidgetStateProperty.all<Color>(const Color.fromARGB(255, 18, 65, 136)),
                overlayColor: WidgetStateProperty.resolveWith<Color?> (
                  (Set<WidgetState> states) {
                    if (states.contains(WidgetState.hovered)) {                   
                      return const Color.fromARGB(255, 248, 251, 255).withValues(alpha: 0.12);
                    }
                    if (states.contains(WidgetState.focused) || states.contains(WidgetState.pressed)) {
                      return const Color.fromARGB(255, 32, 117, 246).withValues(alpha: 0.12);
                    }
                    return null; 
                  },
                ),
              ),
              onPressed: () { },
              child: Text(
                'Settings',
                style: TextStyle(
                  fontSize: 22,  
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Gap(65),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PrintedPiece(piece: bB, width: 60, height: 60),
                SizedBox(width: 20),
                PrintedPiece(piece: wK, width: 60, height: 60),
                SizedBox(width: 20),
                PrintedPiece(piece: bQ, width: 60, height: 60),
                SizedBox(width: 20),
                PrintedPiece(piece: wR, width: 60, height: 60),
              ]
            ),
          ],
        ),
      ),
    );
  }
}

