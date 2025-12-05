import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ActionButton extends StatelessWidget{
  String symbol;
  ActionButton({required this.symbol});
  @override
  Widget build(BuildContext context) {
    return  Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(32)
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Image.asset('assets/images/$symbol.png')),
      );

  }

}