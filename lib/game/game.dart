import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:xo_game/game/board_tile.dart';
import 'package:xo_game/game/line.dart';
import 'package:xo_game/model/game_board_args.dart';

class Game extends StatefulWidget{
  static const String routeName="Game";

  @override
  State<Game> createState() => _GameState();
}

class _GameState extends State<Game> {
  String title="Player 1 turn";

  List<String> boardState=[
     '','','',
     '','','',
     '','',''];
  int player1Score=0;
  int player2Score=0;
  late GameBoardArgs args;
  @override
  Widget build(BuildContext context) {
     args=ModalRoute.of(context)?.settings.arguments as GameBoardArgs;

    return Container(
     decoration: BoxDecoration(
       gradient: LinearGradient(
           begin: Alignment.topLeft,
           end: Alignment.bottomRight,
           colors:[
         Color(0xFF00D2FF),Color(0xFF3A7BD5)
       ] )
     ),
     child: SafeArea(
       child: Scaffold(
         backgroundColor: Colors.transparent,
         body: Column(
           crossAxisAlignment: CrossAxisAlignment.stretch,
           children: [
             Padding(
               padding: const EdgeInsets.all(16.0),
               child: Container(
                 padding: EdgeInsets.symmetric(vertical: 10),
                 decoration: BoxDecoration(borderRadius: BorderRadius.circular(44),color: Colors.white),
                 child: Row(
                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                   children: [
                     Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Text(textAlign: TextAlign.center,'player1 (${args.firstPlayer})'
                           ,style: TextStyle(fontWeight: FontWeight.w700,fontSize: 22,),),
                         Text(textAlign: TextAlign.center,'score ${player1Score}'
                           ,style: TextStyle(fontWeight: FontWeight.w700,fontSize: 22,),),
                       ],
                     ),
                     Column(
                       crossAxisAlignment: CrossAxisAlignment.start,

                       children: [
                         Text(textAlign: TextAlign.center,'player2 (${args.SecondPlayer})'
                           ,style: TextStyle(fontWeight: FontWeight.w700,fontSize: 22,),),
                         Text(textAlign: TextAlign.center,'score ${player2Score}'
                           ,style: TextStyle(fontWeight: FontWeight.w700,fontSize: 22,),),
                       ],
                     ),

                   ],
                 ),
               ),
             ),
             Text("$title",textAlign: TextAlign.center,style: TextStyle(color: Colors.white,fontWeight: FontWeight.w700,fontSize: 36,),),
             Expanded(
               child: Padding(
                 padding: const EdgeInsets.all(32.0),
                 child: Container(

                   decoration: BoxDecoration(borderRadius: BorderRadius.circular(44),color: Colors.white),
                   child: Padding(
                     padding: const EdgeInsets.all(16.0),
                     child: Column(
                       children: [
                         Expanded(
                           child: Row(
                             children: [
                               BoardTile(symbol: boardState[0],
                               index: 0,
                                onButtonClick: onButtonClick
                               ),
                               BoardLine(width: 1,),
                               BoardTile(symbol: boardState[1],
                                 index: 1,
                                 onButtonClick: onButtonClick),
                               BoardLine(width: 1,
                               ),
                               BoardTile(symbol: boardState[2],
                                 index: 2,
                                 onButtonClick: onButtonClick),
                             ],
                           ),
                         ),
                          BoardLine(height: 1,),
                         Expanded(
                           child: Row(
                             children: [
                               BoardTile(symbol: boardState[3],
                                 index: 3,
                                 onButtonClick: onButtonClick),
                               BoardLine(width: 1,),
                               BoardTile(symbol: boardState[4],
                                 index: 4,
                                 onButtonClick: onButtonClick),
                               BoardLine(width: 1,),
                               BoardTile(symbol: boardState[5],
                                 index: 5,
                                 onButtonClick: onButtonClick),
                             ],
                           ),
                         ),
                         BoardLine(height: 1,),
                         Expanded(
                           child: Row(
                             children: [
                               BoardTile(symbol: boardState[6],
                                 index: 6,
                                 onButtonClick: onButtonClick),
                               BoardLine(width: 1,),
                               BoardTile(symbol: boardState[7],
                                 index: 7,
                                 onButtonClick: onButtonClick),
                               BoardLine(width: 1,),
                               BoardTile(symbol: boardState[8],
                                 index: 8,
                                 onButtonClick: onButtonClick),
                             ],
                           ),
                         ),

                       ],
                     ),
                   )
                 ),
               ),
             ),


           ],
         ),
       ),
     ),
   );
  }

int counter=0;


  void onButtonClick(int index){
    if (boardState[index].isNotEmpty) {
      return;
    }
    if (counter%2==0) {
      title ="Player 2 turn";
      boardState[index]=args.firstPlayer;
    }
    else{
      title ="Player 1 turn";

      boardState[index]=args.SecondPlayer;


    }
    counter++;
    if(checkWiner(args.firstPlayer)){
      title ="Player 1 Win";

      Future.delayed(Duration(seconds: 2),restBoard);
      player1Score++;
    }
    else if(checkWiner(args.SecondPlayer)){
      title ="Player 2 Win";

      Future.delayed(Duration(seconds: 2),restBoard);
      player2Score++;

    }
    else if(counter==9){
      Future.delayed(Duration(seconds: 2),(){
        title ="None";

        restBoard();
      });

    }
    setState(() {

    });

  }
  bool checkWiner(String symbol){
    for(int i=0;i< 9;i+=3){
      if (boardState[i]==symbol && boardState[i+1]==symbol&& boardState[i+2]==symbol) {
        return true;
      }
    }
    for(int i=0;i< 3;i+=1) {
      if (boardState[i] == symbol && boardState[i + 3] == symbol &&
          boardState[i + 6] == symbol) {
        return true;
      }
    }
    if (boardState[0]==symbol && boardState[4]==symbol&& boardState[8]==symbol) {
      return true;
    }
    else if (boardState[2]==symbol && boardState[4]==symbol&& boardState[6]==symbol) {
      return true;
    }
    return false;
  }

  void restBoard() {
    boardState=[
      '','','',
      '','','',
      '','',''];
    counter=0;
    setState(() {

    });
  }


}