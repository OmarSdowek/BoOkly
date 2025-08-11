import 'package:bookly/core/helper/extention_navigation.dart';
import 'package:bookly/core/resource/asset_manger.dart';
import 'package:bookly/core/routing/name_routes.dart';
import 'package:bookly/core/theming/app_style.dart';
import 'package:bookly/features/home_screen/ui/views/home_screen.dart';
import 'package:bookly/features/splash/ui/widgets/splash_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
     {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SplashScreenBody(),
    );
  }
}
