import 'package:flutter/material.dart';
import 'package:flutter_animation/uis/animation_container1.dart';
import 'package:flutter_animation/uis/animation_container_ui_2.dart';
import 'package:flutter_animation/uis/hero_animation_list.dart';
import 'package:flutter_animation/utils/navigation_screen.dart';

import 'animated_list.dart';

class AnimationUI extends StatelessWidget {
  const AnimationUI({super.key});


  @override
  Widget build(BuildContext context) {
    NavigationScreen.init(context);
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        title: Text("Animation"),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
          child: Column(
            children: [
              animationContainer1(),
              animationContainer2(),
              animatedListView(),
              heroAnimation(),

            ],
          ),
        ),
      ),
    );
  }


  Widget animationContainer1(){
    return _buildButton(
      title: 'Animation Container 1',
      icon: Icons.ac_unit,
      onTap: (){
        NavigationScreen.navigationScreenRoute(const AnimationContainerUI1());
      }
    );
  }

  Widget animationContainer2(){
    return _buildButton(
        title: 'Animation Container 2',
        icon: Icons.ac_unit,
        onTap: (){
          NavigationScreen.navigationScreenRoute(const AnimationContainerUi2());
        }
    );
  }
  Widget animatedListView(){
    return _buildButton(
        title: 'Animation Listview',
        icon: Icons.list_alt,
        onTap: (){
          NavigationScreen.navigationScreenRoute(const AnimatedListUI());
        }
    );
  }

  Widget heroAnimation(){
    return _buildButton(
        title: 'Hero Animation',
        icon: Icons.hourglass_empty_rounded,
        onTap: (){
          NavigationScreen.navigationScreenRoute(const HeroAnimationList());
        }
    );
  }


  Widget _buildButton({
    required String title,
    required IconData icon,
    required Function() onTap,
}){
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: Colors.white,
          minimumSize: Size(
            double.infinity,
            50,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        ),
        onPressed: onTap,
        child: Align(
          alignment: Alignment.centerLeft,
          child: Row(
            children: [
              Icon(icon),
              const SizedBox(width: 10),
              Text(title),
            ],
          ),
        )
      ),
    );
  }

}
