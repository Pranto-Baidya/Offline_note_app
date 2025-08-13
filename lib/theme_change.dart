

import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.grey.shade200,
    colorSchemeSeed: Colors.greenAccent,
    textTheme: const TextTheme(
      titleSmall: TextStyle(
          color: Colors.black
      ),
      titleMedium: TextStyle(
          color: Colors.black
      ),
      titleLarge: TextStyle(
          color: Colors.black
      ),
      displaySmall: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold
      ),
      displayMedium: TextStyle(
          color: Colors.black
      ),
      displayLarge: TextStyle(
          color: Colors.black
      ),
      bodySmall: TextStyle(
          color: Colors.black
      ),
      bodyMedium: TextStyle(
          color: Colors.black
      ),
      bodyLarge: TextStyle(
          color: Colors.black
      ),
    ),
    listTileTheme: ListTileThemeData(
        tileColor: Colors.white,
        iconColor: Colors.black
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
        color: Colors.black
    ),
    popupMenuTheme: const PopupMenuThemeData(
        color: Colors.white,
        iconColor: Colors.black,
        textStyle: TextStyle(
            color: Colors.black
        )
    ),
    iconTheme: const IconThemeData(
        color: Colors.black
    ),
    cardColor: Colors.white,
    dialogTheme: const DialogThemeData(
        titleTextStyle: TextStyle(color: Colors.black,fontSize: 28),
        contentTextStyle: TextStyle(color: Colors.black),
        backgroundColor: Colors.white
    ),
    navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: Colors.white
    ),
    searchBarTheme:  SearchBarThemeData(
      backgroundColor: WidgetStatePropertyAll(Colors.white),
    ),
    inputDecorationTheme:  InputDecorationTheme(
      fillColor: Colors.white,
      border: OutlineInputBorder(
          borderSide: BorderSide(
              color: Colors.black
          )
      ),
      focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
              color: Colors.black
          )
      ),
      enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
              color: Colors.black
          )
      ),
    ),
    drawerTheme: DrawerThemeData(
      backgroundColor: Colors.grey.shade200,
    )
);

ThemeData darkTheme = ThemeData(
    appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF333334)
    ),
    scaffoldBackgroundColor: Color(0xFF1c1c1d),
    colorSchemeSeed: Colors.greenAccent,
    textTheme: const TextTheme(
      titleSmall: TextStyle(
          color: Colors.white
      ),
      titleMedium: TextStyle(
          color: Colors.white
      ),
      titleLarge: TextStyle(
          color: Colors.white
      ),
      displaySmall: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold
      ),
      displayMedium: TextStyle(
          color: Colors.white
      ),
      displayLarge: TextStyle(
          color: Colors.white
      ),
      bodySmall: TextStyle(
          color: Colors.white
      ),
      bodyMedium: TextStyle(
          color: Colors.white
      ),
      bodyLarge: TextStyle(
          color: Colors.white
      ),
    ),
    listTileTheme: const ListTileThemeData(
        tileColor: Color(0xFF333334),
        iconColor: Colors.white
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
        color: Colors.white
    ),
    popupMenuTheme: const PopupMenuThemeData(
        color: Color(0xFF1c1c1d),
        iconColor: Colors.white,
        textStyle: TextStyle(
            color: Colors.white
        )
    ),

    iconTheme: const IconThemeData(
        color: Colors.white
    ),
    cardColor: Color(0xFF333334),
    dialogTheme: const DialogThemeData(
        titleTextStyle: TextStyle(color: Colors.white,fontSize: 28),
        contentTextStyle: TextStyle(color: Colors.white),
        backgroundColor: Color(0xFF1c1c1d)
    ),
    navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: Color(0xFF1c1c1d)
    ),
    searchBarTheme: const SearchBarThemeData(
      backgroundColor: WidgetStatePropertyAll(Color(0xFF333334)),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      fillColor: Color(0xFF333334),
      border: OutlineInputBorder(
          borderSide: BorderSide(
              color: Colors.white
          )
      ),
      focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
              color: Colors.white
          )
      ),
      enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
              color: Colors.white
          )
      ),
    ),
    drawerTheme: const DrawerThemeData(
        backgroundColor: Color(0xFF1c1c1d)
    )

);