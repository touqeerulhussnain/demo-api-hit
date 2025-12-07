import 'package:flutter/material.dart';

class AppNavigator {
  static to(context, Widget widget) {
    Navigator.push(context, MaterialPageRoute(builder: (c) => widget));
  }
}
