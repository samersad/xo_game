import 'package:flutter/material.dart';
import 'package:xo_game/game/game.dart';

import 'home/home_screen.dart';

void main() {
  runApp( MyApp()); //
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
debugShowCheckedModeBanner: false,
      initialRoute: HomeScreen.routeName,
      routes:
      {
        HomeScreen.routeName : (context) {return HomeScreen();},
        Game.routeName:(context) {return Game();}
        },

    );

  }
}
