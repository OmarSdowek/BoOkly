import 'package:flutter/material.dart';
import 'package:bookly/core/routing/name_routes.dart';
import 'package:bookly/features/splash/ui/splash_screen.dart';
import '../../features/home_screen/data/model/books/books.dart';
import '../../features/home_screen/ui/views/details_screen.dart';
import '../../features/home_screen/ui/views/home_screen.dart';

class RouteGenerationConfig {
  static Route OnGeneration(RouteSettings settings) {
    switch (settings.name) {
      case NameRoutes.Splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case NameRoutes.Home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case NameRoutes.Details:
        final book = settings.arguments;

        if (book is Item) {
          return MaterialPageRoute(
            builder: (_) => DetailsScreen(book: book),
          );
        }
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Error: Book details not provided.'),
            ),
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text("No Route Found")),
          ),
        );
    }
  }
}