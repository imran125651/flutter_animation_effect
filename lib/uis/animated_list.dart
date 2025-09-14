
import 'dart:math';

import 'package:flutter/material.dart';

import '../utils/utils.dart';

class AnimatedListUI extends StatefulWidget {
  const AnimatedListUI({super.key});

  @override
  State<AnimatedListUI> createState() => _AnimatedListUIState();
}

class _AnimatedListUIState extends State<AnimatedListUI> {

  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final _random = Random();

  List<int> item = [];

  final List<Color> _backgroundColor = [];
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Animated List"),
      ),
      body: Center(
        child: AnimatedList(
          key: _listKey,
          scrollDirection: Axis.vertical,
          initialItemCount: item.length,
          itemBuilder: (context, index, animation) {
            return SizeTransition(
              sizeFactor: animation,
              axis: Axis.vertical,
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: Card(
                  color: _backgroundColor[index],
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Item ${item[index]}",
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white),
                        ),

                        _iconButton(index),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        )
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: item.isEmpty ? Colors.black : _backgroundColor[0],
        onPressed: (){
          _addItem();
        },
        label: Text("+ Add", style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _iconButton(int index){
    return IconButton(
      onPressed: () {
        removeItem(index);
      },
      icon: Icon(Icons.remove_circle_outline, size: 30)
    );
  }
  
  void _addItem(){
    backgroundColor();
    item.insert(0, item.length);
    _listKey.currentState?.insertItem(0, duration: Duration(milliseconds: 400));
    print(item);
    print(_backgroundColor.length);

    Utils.successMessage(mess: "Data has been saved successfully");
  }
  
  void removeItem(int index){
    final Color removedColor = _backgroundColor[index];
    final removed = item.removeAt(index);
    _backgroundColor.removeAt(index);
    _listKey.currentState?.removeItem(
      index,
      duration: Duration(milliseconds: 400),
      (context, animation) {
        return SizeTransition(
          sizeFactor: animation,
          axis: Axis.vertical,
          child: _tile(removed, removedColor, index),
        );
      },
    );

    Utils.failedMessage(mess: "Data has been deleted successfully");
  }

  void backgroundColor(){
    setState(() {
      List<Color> tempColor = [];
      tempColor.add(Colors.primaries[_random.nextInt(Colors.primaries.length)]);
      tempColor.addAll(_backgroundColor);

      _backgroundColor.clear();
      _backgroundColor.addAll(tempColor);
    });
  }


  Widget _tile(int value, Color color, int index) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: Card(
        color: color,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Item $value",
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white),
              ),

              Padding(
                padding: const EdgeInsets.only(right: 8.8),
                child: Icon(Icons.remove_circle_outline, size: 30),
              )
            ],
          ),
        ),
      ),
    );
  }

}
