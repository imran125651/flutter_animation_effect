import 'package:flutter/material.dart';

class NavigationScreen{
  static late BuildContext _context;

  static void init(BuildContext context){
    _context = context;
  }

  static Future<dynamic> navigationScreenRoute(Widget screen){
    return Navigator.push(_context, MaterialPageRoute(builder: (context) => screen));
  }
}