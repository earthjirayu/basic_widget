import 'package:flutter/material.dart';
import 'dart:math'; 

void main() {
  runApp(const DiceApp());
}

class DiceApp extends StatefulWidget {
  const DiceApp({super.key});

  @override
  State<DiceApp> createState() => _DiceAppState();
}

class _DiceAppState extends State<DiceApp> {
  String activeDice = 'assets/images/dice-1.png';

  void rollDice() {
    setState(() { 
      var diceNum = Random().nextInt(6) + 1; 
      activeDice = 'assets/images/dice-$diceNum.png'; 
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container( 
          decoration: const BoxDecoration(
            gradient: LinearGradient( 
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.white,
                Colors.blue,
                Colors.green,
              ],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min, 
              children: [
                Image.asset(
                  activeDice,
                  width: 200,
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: rollDice, 
                  style: TextButton.styleFrom( 
                    backgroundColor: Colors.white, 
                    padding: const EdgeInsets.all(16), 
                  ),
                  child: const Text(
                    "Roll the Dice", 
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}