import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xFFF6F6F6),
        appBar: AppBar(
          title: Text(
            "Dice",
            style: TextStyle(
              color: Color(0xFF3A323D),
              fontWeight: FontWeight.bold,
              fontFamily: 'Birthstone',
              fontSize: 35,
            ),
          ),
          centerTitle: true,
          backgroundColor: Color(0xFFD6D4E0),
          elevation: 12.0,
          shadowColor: Colors.black.withAlpha((0.4 * 255).round()),
        ),
        body: DicePage(),
      ),
    ),
  );
}

class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  var leftDicNum = 6;
  var rightDicNum = 2;

  void changeDiceFace() {
    setState(() {
      leftDicNum = Random().nextInt(6) + 1; // 1-6
      rightDicNum = Random().nextInt(6) + 1; // 1-6

      print('dNumber = $leftDicNum');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextButton(
                onPressed: () {
                  changeDiceFace();
                },
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                child: Image.asset('images/d$leftDicNum.png'),
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextButton(
                onPressed: () {
                  changeDiceFace();
                },
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                child: Image.asset('images/d$rightDicNum.png'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
