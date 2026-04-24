import 'package:flutter/material.dart';
import 'pages/receita_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ReceitaPage(),
    );
  }
}