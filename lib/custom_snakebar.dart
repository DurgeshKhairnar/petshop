




import 'package:flutter/material.dart';

class CustomSnakeBar{
    static showSnakeBar(String img,BuildContext context,bool flag){
      ScaffoldMessenger.of(context).removeCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
       SnackBar(
        backgroundColor:Colors.deepOrange,
        behavior: SnackBarBehavior.floating,
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        shape:RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(24),
  ),
        content:Row(
          children: [
            Text(           
               (flag)? "Alredy exist" : "Add The Product In Cart",
               style:TextStyle(
                fontSize:15,
                fontWeight:FontWeight.bold
               ),
               
            ),
            Spacer(),      
          ]
        ),

        )
      );
    }
}