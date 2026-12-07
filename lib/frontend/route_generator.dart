import 'package:flutter/material.dart';
import 'package:voidchess/frontend/main_menu.dart';
import 'package:voidchess/frontend/game_view.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    // Getting arguments passed in while calling Navigator.pushNamed
    final args = settings.arguments;

    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => MainMenu());
      case '/game_view':
        // Validation of correct data type
        if (args is ({String data, int timeControlMinutes})) {
          return MaterialPageRoute(
            builder: (_) => GameView(
                  data: args.data,
                  timeControlMinutes: args.timeControlMinutes,
                ),
          );
        }
        return _errorRoute();
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(builder: (_) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Error'),
        ),
        body: Center(
          child: Text('ERROR'),
        ),
      );
    });
  }
}