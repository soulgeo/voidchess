import 'package:flutter/material.dart';
import 'package:voidchess/frontend/route_generator.dart';
import 'package:google_fonts/google_fonts.dart';


void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Void Chess',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        textTheme: GoogleFonts.cinzelTextTheme(),
      ),
      initialRoute: '/',
      onGenerateRoute: RouteGenerator.generateRoute,
    );
  }
}

