import 'package:flutter/material.dart';

import '../resource/asset_manger.dart';
import '../theming/app_style.dart';

class Rate extends StatelessWidget {
  final String rate;
   Rate({super.key, required this.rate});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(Assetimages.star),
        const SizedBox(width: 6,),
        Text("3.9" , style: AppStyle().white14regular,)
      ],
    );
  }
}
