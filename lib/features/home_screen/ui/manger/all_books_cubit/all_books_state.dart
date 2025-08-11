part of 'all_books_cubit.dart';

@immutable
sealed class AllBooksState {}

final class AllBooksInitial extends AllBooksState {}
final class AllBooksLoading extends AllBooksState {}
final class AllBooksSuccess extends AllBooksState {
 final List<Item> book;
 AllBooksSuccess(this.book);
}

final class AllBooksError extends AllBooksState {
  final String error;
  AllBooksError(this.error);
}

