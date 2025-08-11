import 'package:bookly/core/di/service_locator.dart';
import 'package:bookly/core/network/api_service.dart';
import 'package:bookly/core/routing/name_routes.dart';
import 'package:bookly/core/routing/route_generation_config.dart';
import 'package:bookly/core/theming/app_color.dart';
import 'package:bookly/features/home_screen/ui/manger/best_sellers_cubit/best_sellers_cubit.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bookly/features/home_screen/data/repo/home_repo_impl.dart';
import 'features/home_screen/ui/manger/all_books_cubit/all_books_cubit.dart';
class Bookly extends StatelessWidget {
  const Bookly({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider<AllBooksCubit>(
              create: (context) => AllBooksCubit(getit.get<HomeRepoImplement>())..getAllbooks(),
            ),
            BlocProvider<BestSellersCubit>(
              create: (context) => BestSellersCubit(getit.get<HomeRepoImplement>())..getBestSellers(),
            ),
            // أضف المزيد من Cubits هنا بنفس الطريقة
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData.dark().copyWith(
              scaffoldBackgroundColor: AppColor.primaryColor,
            ),
            onGenerateRoute: RouteGenerationConfig.OnGeneration,
            initialRoute: NameRoutes.Splash,
          ),
        );
      },
    );
  }
}
