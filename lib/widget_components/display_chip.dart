import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/milk.dart';

class DisplayChip{
  Widget chip(String record,String type){
    return Card(
      color:Color.fromRGBO(67, 66, 86, 1.0),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 6),
        child: Column(
          children: [
            Text(record,style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
            Text(type,style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
          ],
        ),
      ),
    );
  }

  Widget filterChip(String time){
    return Chip(label: Text(time),
      color: WidgetStatePropertyAll(Colors.lightBlue),
      labelStyle: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
      side: BorderSide(color:Colors.lightBlue),);
  }
}