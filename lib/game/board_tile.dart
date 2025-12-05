import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

typedef OnButtonClick=void Function(int);
class BoardTile extends StatelessWidget{
  String symbol;
  int index;
  OnButtonClick onButtonClick;
  BoardTile({required this.symbol ,required this.onButtonClick,required this.index});
  @override
  Widget build(BuildContext context) {
   return    Expanded(
       child:Padding(
         padding: const EdgeInsets.all(8.0),
         child: InkWell(
           onTap: (){
             onButtonClick(index);
           },
           child: symbol.isEmpty? Container()
               :
           Image.asset('assets/images/$symbol.png'),
         ),
       ));

  }

}