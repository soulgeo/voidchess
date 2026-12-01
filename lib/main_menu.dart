import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'print_piece.dart';
import 'package:gap/gap.dart';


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
            Gap(30),
            Transform.scale(
              scaleX: 1.0,
              scaleY: 1.25,
              child: Text(
                "Void Chess",
                style: TextStyle (
                  fontSize: 54,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 8, 75, 162),
                ),
              ),
            ),
            Gap(110),
            TextButton(
              style: ButtonStyle(
                fixedSize: WidgetStateProperty.all<Size>(const Size(210, 60)),
                foregroundColor: WidgetStateProperty.all<Color>(const Color.fromARGB(255, 179, 212, 255)),
                backgroundColor: WidgetStateProperty.all<Color>(const Color.fromARGB(255, 18, 65, 136)),
                overlayColor: WidgetStateProperty.resolveWith<Color?>(
                  (Set<WidgetState> states) {
                    if (states.contains(WidgetState.hovered)) {                   
                      return const Color.fromARGB(255, 50, 134, 202).withValues(alpha: 0.12);
                    }
                    if (states.contains(WidgetState.focused) || states.contains(WidgetState.pressed)) {
                      return Colors.blue.withValues(alpha: 0.12);
                    }
                    return null; 
                  },
                ),
              ),
              onPressed: () {
                Navigator.of(context).pushNamed(
                  '/game_view',
                  arguments: (data: 'Hello there from the first page!', initialTurnP1: true, timeControl: 1)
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
                fixedSize: WidgetStateProperty.all<Size>(const Size(210, 60)),
                foregroundColor: WidgetStateProperty.all<Color>(const Color.fromARGB(255, 179, 212, 255)),
                backgroundColor: WidgetStateProperty.all<Color>(const Color.fromARGB(255, 18, 65, 136)),
                overlayColor: WidgetStateProperty.resolveWith<Color?> (
                  (Set<WidgetState> states) {
                    if (states.contains(WidgetState.hovered)) {                   
                      return const Color.fromARGB(255, 50, 134, 202).withValues(alpha: 0.12);
                    }
                    if (states.contains(WidgetState.focused) || states.contains(WidgetState.pressed)) {
                      return Colors.blue.withValues(alpha: 0.12);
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
                PrintPiece(type: 'bishop', color: 'black', width: 60, height: 60),
                SizedBox(width: 20),
                PrintPiece(type: 'king', color: 'white', width: 60, height: 60),
                SizedBox(width: 20),
                PrintPiece(type: 'queen', color: 'black', width: 60, height: 60),
                SizedBox(width: 20),
                PrintPiece(type: 'rook', color: 'white', width: 60, height: 60),
              ]
            ),
          ],
        ),
      ),
    );
  }
}

