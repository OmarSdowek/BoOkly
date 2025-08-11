import 'package:flutter/material.dart';

import '../theming/app_style.dart';
class Price extends StatelessWidget {
  final String price;
   Price({super.key, required this.price});

  @override
  Widget build(BuildContext context) {
    return Text("${price} €" , style: AppStyle().white15bold,);
  }
}
