import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_animation/widgets/animation_opacity.dart';

class AnimationContainerUi extends StatefulWidget {
  const AnimationContainerUi({super.key});

  @override
  State<AnimationContainerUi> createState() => _AnimationContainerUiState();
}

class _AnimationContainerUiState extends State<AnimationContainerUi> {
  double height = 200;
  double width = 200;
  double borderRadius = 5;
  double borderWidth = 1;
  Color color = Colors.white;
  final Random _random = Random();


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedContainer(
          duration: Duration(milliseconds: 500),
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: color,
            border: Border.all(
              color: Colors.pink,
              width: borderWidth,
            ),
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),

        SizedBox(height: 20),
        _buildButton(),


        SizedBox(height: 50),
      ],
    );
  }

  Widget _buildButton(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        ElevatedButton(
            onPressed: (){
              setState(() {
                if(width == 200){
                  width = 150;
                  height = 150;
                }
                else{
                  height = 200;
                  width = 200;
                }
              });
            },
            child: Text("Size")
        ),

        ElevatedButton(
            onPressed: (){
              setState(() {
                color = Colors.primaries[_random.nextInt(Colors.primaries.length)].shade200;
              });
            },
            child: Text("Color")
        ),

        ElevatedButton(
            onPressed: (){
              setState(() {
                borderWidth = _random.nextInt(50).toDouble();
              });
            },
            child: Text("Border")
        ),

        ElevatedButton(
            onPressed: (){
              setState(() {
                borderRadius = _random.nextInt(100).toDouble();
              });
            },
            child: Text("Radius")
        ),
      ],
    );
  }
}
