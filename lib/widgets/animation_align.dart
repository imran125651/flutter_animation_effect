import 'package:flutter/material.dart';

class AnimationAlign extends StatefulWidget {
  const AnimationAlign({super.key});

  @override
  State<AnimationAlign> createState() => _AnimationAlignState();
}

class _AnimationAlignState extends State<AnimationAlign> {
  Alignment _alignment = Alignment.center;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Animated Align",
          style: TextStyle(
            fontSize: 25,
            decoration: TextDecoration.underline,
            fontWeight: FontWeight.bold,
          ),
        ),

        Container(
          width: MediaQuery.of(context).size.width - 50,
          height: 400,
          color: Colors.deepPurple.shade100,
          child: AnimatedAlign(
            duration: Duration(milliseconds: 1500),
            curve: Curves.easeInOutCirc,
            heightFactor: 5,
            widthFactor: 2,
            alignment: _alignment,
            child: Container(
              width: 100,
              height: 100,
              color: Colors.red,
            ),
          ),
        ),


        const SizedBox(height: 10),
        _buildAlignButton(),
        const SizedBox(height: 50),
      ],
    );
  }

  Widget _buildAlignButton(){
    return Wrap(
      alignment: WrapAlignment.spaceAround,
      children: [
        ElevatedButton(
            onPressed: (){
              setState(() {
                _alignment = Alignment.topLeft;
              });
            },
            child: Text("Align Top")
        ),
        ElevatedButton(
            onPressed: (){
              setState(() {
                _alignment = Alignment.topCenter;
              });
            },
            child: Text("Top Center Bottom")
        ),

        ElevatedButton(
            onPressed: (){
              setState(() {
                _alignment = Alignment.topRight;
              });
            },
            child: Text("Top Center Right")
        ),

        ElevatedButton(
          onPressed: (){
            setState(() {
              _alignment = Alignment.centerLeft;
            });
          },
          child: Text("Align Center Left")
        ),
        ElevatedButton(
            onPressed: (){
              setState(() {
                _alignment = Alignment.center;
              });
            },
            child: Text("Center")
        ),
        ElevatedButton(
          onPressed: (){
            setState(() {
              _alignment = Alignment.centerRight;
            });
          },
          child: Text("Align Center Right")
        ),


        ElevatedButton(
          onPressed: (){
            setState(() {
              _alignment = Alignment.bottomLeft;
            });
          },
          child: Text("Bottom Left")
        ),
        ElevatedButton(
          onPressed: (){
            setState(() {
              _alignment = Alignment.bottomCenter;
            });
          },
          child: Text("Bottom Center")
        ),
        ElevatedButton(
            onPressed: (){
              setState(() {
                _alignment = Alignment.bottomRight;
              });
            },
            child: Text("Bottom Right")
        ),

      ],
    );
  }
}
