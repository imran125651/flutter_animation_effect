import 'dart:math';

import 'package:flutter/material.dart';

class PaddingAnimation extends StatefulWidget {
  const PaddingAnimation({super.key});

  @override
  State<PaddingAnimation> createState() => _PaddingAnimationState();
}

class _PaddingAnimationState extends State<PaddingAnimation> {
  double padding = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Colors.deepPurple.shade200,
          child: AnimatedPadding(
            duration: Duration(milliseconds: 500),
            curve: Curves.easeOutSine,
            padding: EdgeInsets.all(padding),
            child: Container(
              height: 200,
              width: 200,
              color: Colors.deepPurple,
            ),
          ),
        ),

        SizedBox(height: 20),
        ElevatedButton(
          onPressed: (){
            setState(() {
              padding = Random().nextInt(50).toDouble();
            });
          },
          child: Text("Random Padding")
        ),
        SizedBox(height: 50),
      ],
    );
  }
}
