import 'package:bookly/core/network/api_service.dart';
import 'package:bookly/core/network/end_point.dart';
import 'package:bookly/features/home_screen/data/model/books/books.dart';
import 'package:bookly/features/home_screen/data/repo/home_repo.dart';
import 'package:dartz/dartz.dart';

class HomeRepoImplement implements HomeRepo {
  final ApiService apiService;

  HomeRepoImplement(this.apiService);
  @override
  Future<Either<String, List<Item>>> FetchAllBooks() async {
    try {
      final response = await apiService.getData(
        endPoint: EndPoint.endPoint,
        query: {"q": "Sport", "sorting": "sorting", "Filtering": "free-books"},
      );

      if (response == null || response is! Map<String, dynamic>) {
        return left("Invalid response format");
      }

      final booksJson = response["items"] as List<dynamic>? ?? [];
      final books = booksJson.map((json) => Item.fromJson(json)).toList();
      return right(books);
    } catch (e) {
      return left(e.toString());
    }
  }

  @override
  Future<Either<String, List<Item>>> FetchBestSellerBooks() async {
    try {
      final response = await apiService.getData(
        endPoint: EndPoint.endPoint,
        query: {"q": "Sport", "sorting": "sorting", "Filtering": "paid"},
      );

      if (response == null || response is! Map<String, dynamic>) {
        return left("Invalid response format");
      }

      final booksJson = response["items"] as List<dynamic>? ?? [];
      final books = booksJson.map((json) => Item.fromJson(json)).toList();
      return right(books);
    } catch (e) {
      return left(e.toString());
    }
  }

}
