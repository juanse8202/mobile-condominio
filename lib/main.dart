import 'package:flutter/material.dart';
import 'pages/login_page.dart';  // Importa el LoginPage

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Condominio Login',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: LoginPage(),  // Usa LoginPage como la pantalla inicial
    );
  }
}
