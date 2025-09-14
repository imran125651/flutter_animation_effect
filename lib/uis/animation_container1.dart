import 'dart:async';
import 'dart:math';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animation/utils/utils.dart';

class AnimationContainerUI1 extends StatefulWidget {
  const AnimationContainerUI1({super.key});

  @override
  State<AnimationContainerUI1> createState() => _AnimationContainerUI1State();
}

class _AnimationContainerUI1State extends State<AnimationContainerUI1> {

  Color _boxColor = Colors.deepPurple;
  Color _boxColor2 = Colors.deepOrange;
  double boxX = -1;
  double boxY = -1;

  int boxPositionSecond = 0;
  double boxPositionX = 20;
  double boxPositionY = 20;
  double boxPositionZ = 20;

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
        body: AnimatedContainer(
          height: _width,
          width: _height,
          curve: Curves.easeIn,
          duration: Duration(milliseconds: 900),
          transform:Matrix4.translationValues(boxPositionX, boxPositionY, boxPositionZ),
          //transform: Matrix4.skew(.5, 0.5),
          //transform: Matrix4.identity()..rotateZ(-math.pi / 12),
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
          child: Icon(Icons.computer, size: 30,),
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
      boxPositionZ = 0;
    }
    else if(boxPositionSecond == 2){
      boxPositionX = 280;
      boxPositionY = 20;
      boxPositionZ = 200;
    }
    else if(boxPositionSecond == 3){
      boxPositionX = 280;
      boxPositionY = 380;
      boxPositionZ = 50;
    }
    else if(boxPositionSecond == 4){
      boxPositionX = 20;
      boxPositionY = 380;
      boxPositionZ = 60;
    }

    print("boxPositionSecond:$boxPositionSecond");
    print("boxPositionX:$boxPositionX");
    print("boxPositionY:$boxPositionY");
    print("------------------------------------------------");

  }
}
