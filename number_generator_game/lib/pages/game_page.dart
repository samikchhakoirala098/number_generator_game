import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'dart:math';
import 'number_box.dart';
import 'result_view.dart';

class GamePage extends StatefulWidget {
  const new({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {

  final Random rng = Random();

  int firstNumber = 0;
  int secondNumber = 0;

  int rightAnswers = 0;
  int wrongAnswers = 0;

  int currentRound = 1;

  bool isFinished = false;

  @override
  void initState() {
    super.initState();
    newNumbers();
  }

 
  void newNumbers() {
    firstNumber = rng.nextInt(100) + 1;

    do {
      secondNumber = rng.nextInt(100) + 1;
    } while (secondNumber == firstNumber);
  }

  // Runs when a number is tapped
  void onNumberTap(int tapped) {

    if (isFinished) return;

    int bigger;
    if (firstNumber > secondNumber) {
      bigger = firstNumber;
    } else {
      bigger = secondNumber;
    }

    setState(() {

      if (tapped == bigger) {
        rightAnswers++;
      } else {
        wrongAnswers++;
      }

      if (currentRound < 10) {
        currentRound++;
        newNumbers();
      } else {
        isFinished = true;
      }

    });
  }


  void resetGame() {

    setState(() {
      rightAnswers = 0;
      wrongAnswers = 0;
      currentRound = 1;
      isFinished = false;
      newNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.lightBlue[50],

      appBar: AppBar(
        title: const Text("Number Generator Game"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: SafeArea(

        child: Center(

          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              
              Text(
                isFinished ? "All Rounds Done" : "Round $currentRound of 10",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 10),

         
              if (!isFinished)
                const Text(
                  "Tap the greater number",
                  style: TextStyle(fontSize: 18),
                ),

              const SizedBox(height: 40),

              if (!isFinished)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    NumberBox(
                      value: firstNumber,
                      onTap: () => onNumberTap(firstNumber),
                    ),
                    NumberBox(
                      value: secondNumber,
                      onTap: () => onNumberTap(secondNumber),
                    ),
                  ],
                ),

             
              if (isFinished)
                ResultView(
                  rightAnswers: rightAnswers,
                  wrongAnswers: wrongAnswers,
                  onRestart: resetGame,
                ),

            ],
          ),
        ),
      ),
    );
  }
}