import 'package:antiestafas_client/screens/HomeScreen.dart';
import 'package:antiestafas_client/screens/LoginPage.dart';
import 'package:antiestafas_client/screens/main_page.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Habit Tracker App',
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 255, 65, 65),
          primary: const Color(0xFFFF6B81),
          onPrimary: const Color(0xFFFFFFFF),
          secondary: const Color(0xFFf2f2f2),
          onSecondary: const Color.fromARGB(255, 51, 51, 76),
          surfaceContainerLowest: const Color(0xFFFFFFFF),
          onSurface: const Color.fromARGB(255, 51, 51, 76),
          inverseSurface: const Color.fromARGB(255, 51, 51, 76),
          tertiary: const Color.fromARGB(255, 51, 51, 76),
          onTertiary: const Color(0xFFFFFFFF),
          brightness: Brightness.light,
        ),
        fontFamily: "GoogleSans",
      ),
      darkTheme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 255, 65, 65), //const Color.fromARGB(255, 255, 0, 0),
          brightness: Brightness.dark
        ),
        fontFamily: "GoogleSans"
      ),
      themeMode: ThemeMode.light,
      home: LoginPage(),
    );
  }
}