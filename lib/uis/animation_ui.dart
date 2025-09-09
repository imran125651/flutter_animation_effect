import 'package:flutter/material.dart';
import 'package:flutter_animation/uis/animation_container.dart';
import 'package:flutter_animation/utils/navigation_screen.dart';

import 'animated_list.dart';

class AnimationUI extends StatelessWidget {
  const AnimationUI({super.key});


  @override
  Widget build(BuildContext context) {
    NavigationScreen.init(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Animation"),
      ),
      body: Center(
        child: Column(
          children: [
            animationContainer(),
            animatedListView(),

          ],
        ),
      ),
    );
  }

  Widget animationContainer(){
    return ElevatedButton(
      onPressed: () async{
        final res = await NavigationScreen.navigationScreenRoute(const AnimationContainerUI());
        print("---------res:$res");
      },
      child: Text("Animation Container")
    );
  }
  Widget animatedListView(){
    return ElevatedButton(
      onPressed: () {
        NavigationScreen.navigationScreenRoute(AnimatedListUI());
      },
      child: Text("Animation List View")
    );
  }
}
