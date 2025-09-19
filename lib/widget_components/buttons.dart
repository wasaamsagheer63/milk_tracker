import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Buttons{
  Widget button(String name,Function onPressed,{bool save = false, bool cancel = false,bool price = false,bool goal =false}){
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: save || price || goal ?Color.fromRGBO(
          10,
          197,
          4,
          0.9490196078431372,
        ):cancel ? Color.fromRGBO(
          81,
          83,
          81,
          0.6490196078431372,
        ):null,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(price || goal ?10:15),
        ),
      ),
      onPressed: () =>onPressed(),
      child: Padding(
        padding: price?EdgeInsets.symmetric(horizontal: 100) :
        goal?EdgeInsets.symmetric(horizontal: 113)
            :EdgeInsets.all(4.0),
        child: Text(
          name,
          style: TextStyle(
            color:Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}