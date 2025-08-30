import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  iconTheme: IconThemeData(color: Colors.black),
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.white,
    centerTitle: true,
    titleTextStyle: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
  ),
  textTheme: TextTheme(
    headlineLarge: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
    labelSmall: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
    bodyMedium: TextStyle(color: Colors.black, fontWeight: FontWeight.w400),
    bodyLarge: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
    displayMedium: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
    displaySmall: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
    bodySmall: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
    headlineSmall: TextStyle(
      color: const Color.fromARGB(255, 103, 103, 103),
      fontWeight: FontWeight.w400,
    ),
  ),
  primaryColor: Colors.black,
  highlightColor: Colors.white,
);

ThemeData darkTheme = ThemeData(
  iconTheme: IconThemeData(color: Colors.white),
  scaffoldBackgroundColor: Colors.black,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.black,
    centerTitle: true,
    titleTextStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
  ),
  textTheme: TextTheme(
    headlineLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
    labelSmall: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
    bodyMedium: TextStyle(color: Colors.white, fontWeight: FontWeight.w400),
    bodyLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
    displayMedium: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
    displaySmall: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
    bodySmall: TextStyle(
      color: const Color.fromARGB(255, 224, 224, 224),
      fontWeight: FontWeight.w500,
    ),
    headlineSmall: TextStyle(
      color: const Color.fromARGB(255, 204, 203, 203),
      fontWeight: FontWeight.w400,
    ),
  ),
  cardColor: Colors.white,
  focusColor: Colors.black,
);

bool selectedTheme = true;
