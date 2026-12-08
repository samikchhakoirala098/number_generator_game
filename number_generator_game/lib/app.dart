import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:number_generator_game/pages/game_page.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GamePage(),
    );
  }
}