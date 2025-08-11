import 'package:flutter/cupertino.dart';

extension NavigatorHelper on BuildContext{

  Future<void> pushName(String name , {Object? arguments})async {
    Navigator.of(this).pushNamed(name , arguments: arguments);
  }

  Future<void> pushReplacementName(String name , {Object? arguments})async {
    Navigator.of(this).pushReplacementNamed(name , arguments: arguments);
  }

  Future<void> pop()async {
    Navigator.of(this).pop();
  }

}