import 'package:flutter/material.dart';

class AnimationOpacity extends StatefulWidget {
  const AnimationOpacity({super.key});

  @override
  State<AnimationOpacity> createState() => _AnimationOpacityState();
}

class _AnimationOpacityState extends State<AnimationOpacity> {
  double height = 200;
  double width = 200;
  double opacity = 0;
  int durationMillisecond = 1500;


  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 1), (){
      setState(() {
        opacity = 0.5;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedOpacity(
          duration: Duration(milliseconds: 600),
          opacity: opacity,
          curve: Curves.linear,
          child: Container(
            width: width,
            height: height,
            color: Colors.red,
          ),
        ),

        SizedBox(height: 20),
        _buildSlider(),
        SizedBox(height: 5),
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
                durationMillisecond = 1500;
                opacity = 0;
              });
            },
            child: Text("Opacity 0")
        ),
        ElevatedButton(
            onPressed: (){
              setState(() {
                durationMillisecond = 1500;
                opacity = 0.5;
              });
            },
            child: Text("Opacity 0.5")
        ),

        ElevatedButton(
          onPressed: (){
            setState(() {
              durationMillisecond = 1500;
              opacity = 1;
            });
          },
          child: Text("Opacity 1")
        ),
      ],
    );
  }

  Widget _buildSlider(){
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: opacity),
      duration: Duration(milliseconds: durationMillisecond),
      curve: Curves.ease,
      builder: (context, animatedValue, child) {
        return Slider(
          value: animatedValue,
          onChanged: (newValue){
            setState(() {
              opacity = newValue;
              durationMillisecond = 0;
            });
          }
        );
      },
    );
  }

}
