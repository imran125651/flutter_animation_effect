import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_animation/widgets/animation_container_design.dart';
import 'package:flutter_animation/widgets/animation_opacity.dart';
import 'package:flutter_animation/widgets/padding_animation.dart';

import '../widgets/animated_switcher.dart';
import '../widgets/animation_align.dart';

class AnimationContainerUi2 extends StatefulWidget {
  const AnimationContainerUi2({super.key});

  @override
  State<AnimationContainerUi2> createState() => _AnimationContainerUi2State();
}

class _AnimationContainerUi2State extends State<AnimationContainerUi2> {
  double height = 200;
  double width = 200;
  double borderRadius = 5;
  double borderWidth = 1;
  Color color = Colors.white;
  final Random _random = Random();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Animation Container 2"),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              AnimationContainerUi(),

              AnimationOpacity(),

              PaddingAnimation(),

              AnimationAlign(),

              AnimatedSwitcherUI(),
            ],
          ),
        ),
      ),
    );
  }



}
