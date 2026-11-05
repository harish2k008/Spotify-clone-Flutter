import 'package:flutter/material.dart';
import 'package:spotify_clone/core/config/theme/app-colors.dart';

class apptheme{
 static final lighttheme=ThemeData(
     primaryColor: appcolor.primary,
     scaffoldBackgroundColor: appcolor.lightcolor,
     brightness:Brightness.light,
     fontFamily: 'Satoshi',
    inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor:const Color.fromARGB(0, 170, 170, 170),
        contentPadding: EdgeInsets.all(20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(
            color: Colors.white,
            width: 0.7,
          )
        ) ,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(
            color: const Color.fromARGB(255, 0, 0, 0),
            width: 0.7,
          )
        ) 
      ),
     elevatedButtonTheme: ElevatedButtonThemeData(
      style:ElevatedButton.styleFrom(
         backgroundColor: appcolor.primary,
         textStyle: const TextStyle(
          fontSize: 20,
          fontWeight:FontWeight.bold,
         ),
         shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
         )
      )
     )

 ); 


  static final darktheme=ThemeData(
     primaryColor: appcolor.primary,
     scaffoldBackgroundColor: appcolor.darkblackground,
     brightness:Brightness.dark,
     fontFamily: 'Satoshi',
     inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor:Colors.transparent,
        contentPadding: EdgeInsets.all(20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(
            color: Colors.white,
            width: 0.7,
          )
        ) ,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(
            color: Colors.white,
            width: 0.7,
          )
        ) 
      ),
     elevatedButtonTheme: ElevatedButtonThemeData(
      style:ElevatedButton.styleFrom(
         backgroundColor: appcolor.primary,
         textStyle: const TextStyle(
          fontSize: 20,
          fontWeight:FontWeight.bold,
         ),
         shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
         )
      )
     )

 );
}

