import 'dart:async';
import 'dart:math';
import 'dart:math' as math;
import 'package:vector_math/vector_math_64.dart' as vmath;
import 'package:flutter/material.dart';

class AnimationContainerUI extends StatefulWidget {
  const AnimationContainerUI({super.key});

  @override
  State<AnimationContainerUI> createState() => _AnimationContainerUIState();
}

class _AnimationContainerUIState extends State<AnimationContainerUI> {

  Color _boxColor = Colors.deepPurple;
  Color _boxColor2 = Colors.deepOrange;
  double boxX = -1;
  double boxY = -1;

  int boxPositionSecond = 0;
  double boxPositionX = 20;
  double boxPositionY = 20;

  double _width = 150;
  double _height = 150;
  double _borderRadius = 10;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if(didPop){
          return;
        }
        Navigator.pop(context, "Hello");
      },
      child: Scaffold(
        backgroundColor: Colors.deepPurple[200],
        appBar: AppBar(
          title: Text("Animation Container"),
        ),
        body: Center(
          child: AnimatedContainer(
            height: _width,
            width: _height,
            curve: Curves.easeIn,
            duration: Duration(milliseconds: 1800),
            //transform:Matrix4.translationValues(boxPositionX, boxPositionY, 0.0),
            //transform: Matrix4.skew(.5, 0.5),
            transform: Matrix4.identity()..rotateZ(-math.pi / 12),
            decoration: BoxDecoration(
              //color: _boxColor,
              borderRadius: BorderRadius.circular(_borderRadius),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                transform: GradientRotation(10.8),
                colors: [
                  _boxColor,
                  _boxColor2,
                ]
              )
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: (){
            if(_timer == null){
              _timer = Timer.periodic(Duration(seconds: 1), (time){
                boxPosition(time);
                _onTap();
              });
            }


          },
          child: Icon(Icons.refresh),
        ),
      ),
    );
  }

  void _moveTab(){
    setState(() {
      boxX = 0;
      boxY = 0;
    });
  }
  void _onTap(){
    //_moveTab();
    setState(() {
     // _boxColor = Colors.pink;
     //  _height = Random().nextInt(300).toDouble();
     //  _width = Random().nextInt(300).toDouble();
     //  _borderRadius = Random().nextInt(50).toDouble();




      _boxColor =randomColor();
      _boxColor2 = randomColor();



    });
  }

  Color randomColor(){
    return Colors.accents[Random().nextInt(Colors.accents.length)];
    //return Colors.primaries[Random().nextInt(Colors.primaries.length)];
  }

  void boxPosition(Timer timer){
    if(boxPositionSecond == 4){
      boxPositionSecond = 1;
    }
    else{
      boxPositionSecond++;
    }


    if(boxPositionSecond == 1){
      boxPositionX = 20;
      boxPositionY = 20;
    }
    else if(boxPositionSecond == 2){
      boxPositionX = 280;
      boxPositionY = 20;
    }
    else if(boxPositionSecond == 3){
      boxPositionX = 280;
      boxPositionY = 380;
    }
    else if(boxPositionSecond == 4){
      boxPositionX = 20;
      boxPositionY = 380;
    }

    print("boxPositionSecond:$boxPositionSecond");
    print("boxPositionX:$boxPositionX");
    print("boxPositionY:$boxPositionY");
    print("------------------------------------------------");

  }
}
