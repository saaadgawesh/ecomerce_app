import 'package:ecommerce_app/core/constants/Appcolor.dart';
import 'package:flutter/material.dart';

class Appthem {
  static ThemeData lighthem = ThemeData(
    appBarTheme: AppBarTheme(color: Color.fromARGB(255, 88, 133, 178)),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      sizeConstraints: BoxConstraints(maxWidth: 200, maxHeight: 50),
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Appcolor.textfieldColor,
      ),
      titleMedium: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: Colors.grey,
      ),
      titleSmall: TextStyle(color: Appcolor.textfieldColor),
      bodyLarge: TextStyle(),
      bodyMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: Color.fromARGB(255, 88, 133, 178),
      ), //for floating action button
      bodySmall: TextStyle(),
    ),
  );
}
