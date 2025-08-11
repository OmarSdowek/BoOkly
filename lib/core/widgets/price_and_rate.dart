import 'package:bookly/core/widgets/price.dart';
import 'package:bookly/core/widgets/rate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resource/asset_manger.dart';
import '../theming/app_style.dart';

class PriceAndRate extends StatelessWidget {
  final String price;
  final String rate;
   PriceAndRate({super.key, required this.price, required this.rate});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
       Price(price: price,),
        const Spacer(),
        Rate(rate: rate,)
      ],
    );
  }
}
