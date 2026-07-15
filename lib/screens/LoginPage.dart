import 'package:antiestafas_client/screens/HomeScreen.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key,});


  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final _textController = TextEditingController();

  void _handleLoginButtonPressed(){
    print("TextField: ${_textController.text}");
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
        title: Text("Inicio de sesión", style: TextStyle(color: colors.onPrimary, fontWeight: FontWeight.bold, fontSize: 28),),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 35),
              child: TextField(
                controller: _textController,
                decoration: InputDecoration(
                  hintText: "Contraseña",
                  hintStyle: TextStyle(
                    color: colors.onSecondary.withAlpha(120),
                  ),
                  hintFadeDuration: Duration(milliseconds: 500),
                ),
                obscureText: true,
              )
            ),
            SizedBox(height: 20,),
            // SizedBox(height: 20,),
            TextButton(onPressed: _handleLoginButtonPressed, child: Text("Ingresar")),
          ],
        ),
      ),
    );
  }
}