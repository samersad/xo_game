import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BoardLine extends StatelessWidget{
  double width;
  double height;
  BoardLine({this.width=double.infinity,this.height=double.infinity});
  @override
  Widget build(BuildContext context) {
   return   Padding(
     padding: const EdgeInsets.symmetric(horizontal: 5),
     child: Container(

       width: width,
       height:height ,
       color: Colors.black,
     ),
   );

  }

}