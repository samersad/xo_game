import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:xo_game/game/game.dart';
import 'package:xo_game/home/action_button.dart';
import 'package:xo_game/model/game_board_args.dart';

class HomeScreen extends StatelessWidget{
  static const String routeName="Home";
  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(fit: BoxFit.fill,
              image: AssetImage('assets/images/background.png')),
      ),
        child: SafeArea(
          child: Scaffold(
            backgroundColor: Colors.transparent,
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,

              children: [
                Text('Pick who goes first?',
                  style: TextStyle(color:Colors.white,fontSize: 24,fontWeight: FontWeight.w500),),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [

                      Expanded(
                        child: InkWell(
                          onTap:(){
                         Navigator.of(context).pushNamed(Game.routeName,
                             arguments:GameBoardArgs(
                                 firstPlayer: "X",
                                 SecondPlayer: "O"));
                          },
                            child: ActionButton(symbol: 'X'),
                        ),
                      ),

                      SizedBox(width: 16,),
                      Expanded(
                        child: InkWell(
                          onTap:(){
                            Navigator.of(context).pushNamed(Game.routeName,
                                arguments:GameBoardArgs(
                                    firstPlayer:"O"
                                    ,SecondPlayer:"X"
                                )
                            );
                          },
                          child: ActionButton(symbol: 'O'),
                        ),
                      ),
                    ],
                  ),
                )

              ],

                ),
          ),

              ),
        ),
          );

  }

}




