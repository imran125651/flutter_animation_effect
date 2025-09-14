import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

class Utils{
  static ToastificationItem successMessage({required String mess}){
    return toastification.show(
      title: Text("Success"),
      alignment: Alignment.bottomCenter,
      type: ToastificationType.success,
      description: Text(mess, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
      animationDuration: Duration(milliseconds: 600),
      autoCloseDuration: Duration(seconds: 5),
      closeButton: ToastCloseButton(),
      style: ToastificationStyle.fillColored,
      animationBuilder: (context, animation, alignment, child) {
        return SizeTransition(
          sizeFactor: animation,
          child: child,
        );
      },
    );
  }

  static ToastificationItem failedMessage({required String mess}){
    return toastification.show(
      title: Text("Error"),
      type: ToastificationType.error,
      alignment: Alignment.bottomCenter,
      description: Text(mess, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
      animationDuration: Duration(milliseconds: 600),
      autoCloseDuration: Duration(seconds: 5),
      closeButton: ToastCloseButton(),
      style: ToastificationStyle.fillColored,
      animationBuilder: (context, animation, alignment, child) {
        return SizeTransition(
          sizeFactor: animation,
          child: child,
        );
      },
    );
  }
}