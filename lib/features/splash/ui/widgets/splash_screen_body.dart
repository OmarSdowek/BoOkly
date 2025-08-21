import 'package:bookly/core/helper/extention_navigation.dart';
import 'package:bookly/core/theming/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/resource/asset_manger.dart';
import '../../../../core/routing/name_routes.dart';
import '../../../../core/theming/app_style.dart';


class SplashScreenBody extends StatefulWidget {
  const SplashScreenBody({super.key});

  @override
  State<SplashScreenBody> createState() => _SplashScreenBodyState();
}

class _SplashScreenBodyState extends State<SplashScreenBody> with TickerProviderStateMixin {
  late AnimationController image;
  late AnimationController text;
  late Animation<Offset> imageAnimation;
  late Animation<Offset> textAnimation;
  @override
  void initState() {
    buildAnimation();

    GoToHome();
    super.initState();
  }

  GoToHome() {
    Future.delayed(
      Duration(seconds: 7),
          () {
        return context.pushReplacementName(NameRoutes.Home);

      },
    );
  }

  buildAnimation() {
    image = AnimationController(vsync: this, duration: Duration(seconds: 4));
    text = AnimationController(vsync: this, duration: Duration(seconds: 4));
    imageAnimation =
        Tween<Offset>(begin: Offset(0, -7), end: Offset.zero).animate(image);
    textAnimation =
        Tween<Offset>(begin: Offset(0, 7), end: Offset.zero).animate(text);

    image.forward();
    text.forward();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SlideTransition(
              position: imageAnimation,
              child: Text("BoOKLY" , style: AppStyle().white30regular.copyWith(color: Color(
                  0xffd5a70d), fontSize: 45.sp , fontWeight: FontWeight.bold)),),
          SizedBox(height: 8.h,),
          SlideTransition(
              position: textAnimation,
              child: Text(
                "Read Your Books",
                style: AppStyle().white14regular.copyWith(fontSize: 25.sp, color: Colors.white,),
              ))
        ],
      ),
    );
  }
}
