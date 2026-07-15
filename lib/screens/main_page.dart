import 'package:antiestafas_client/screens/home_screen.dart';
import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key,});


  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {

  void _handleSelectTab(){
    // setState(() {
    //   selectedTab = tab;
    // });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.secondary,
      appBar: AppBar(
        backgroundColor: colors.primary,
        surfaceTintColor: colors.secondary,
        toolbarHeight: 90,
        title: Text("¡Bienvenido!"),
      ),

      body: HomeScreen(),
    );
  }
}