import 'package:bookly/features/home_screen/data/model/books/books.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo {
  Future<Either<String,List<Item>>> FetchAllBooks();
  Future<Either<String,List<Item>>> FetchBestSellerBooks();


}