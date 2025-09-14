import 'dart:math';

import 'package:flutter/material.dart';

class AnimatedSwitcherUI extends StatefulWidget {
  const AnimatedSwitcherUI({super.key});

  @override
  State<AnimatedSwitcherUI> createState() => _AnimatedSwitcherUIState();
}

class _AnimatedSwitcherUIState extends State<AnimatedSwitcherUI> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Animated Switcher",
          style: TextStyle(
            fontSize: 25,
            decoration: TextDecoration.underline,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 50),
        AnimatedSwitcher(
          duration: Duration(milliseconds: 500),
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, animation) {
            return ScaleTransition(
              scale: animation,
              child: child,
            );

            // return Transform.flip(
            //   scale: animation.value,
            //   child: child,
            // );
          },
          child: Text(
            key: ValueKey(count),
            count.toString(),
            style: TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),


        const SizedBox(height: 50),
        _buildIncrement(),
        const SizedBox(height: 100),
      ],
    );
  }
  Widget _buildIncrement(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: (){
            setState(() {
              count++;
            });
          },
          child: Text("Increment"),
        ),

        IconButton(
            onPressed: (){
              setState(() {
                count = 0;
              });
            },
            icon: Icon(Icons.refresh)
        )
      ],
    );
  }
}
