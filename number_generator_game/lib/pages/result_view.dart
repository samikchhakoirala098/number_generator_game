import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';


class ResultView extends StatelessWidget {
  final int rightAnswers;
  final int wrongAnswers;
  final VoidCallback onRestart;

  const new({
    super.key,
    required this.rightAnswers,
    required this.wrongAnswers,
    required this.onRestart,
  });

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        const Text(
          "Result",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 15),

        Text(
          "Correct : $rightAnswers",
          style: const TextStyle(
            fontSize: 22,
            color: Colors.green,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          "Incorrect : $wrongAnswers",
          style: const TextStyle(
            fontSize: 22,
            color: Colors.red,
          ),
        ),

        const SizedBox(height: 20),

        Text(
          rightAnswers > wrongAnswers ? "You Won" : "You Lose",
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
          ),
        ),

        const SizedBox(height: 20),

        ElevatedButton(
          onPressed: onRestart,
          child: const Text("Restart"),
        ),

      ],
    );
  }
}