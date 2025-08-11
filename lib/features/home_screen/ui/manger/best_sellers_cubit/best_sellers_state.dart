part of 'best_sellers_cubit.dart';

@immutable
sealed class BestSellersState {}

final class BestSellersInitial extends BestSellersState {}
final class BestSellersLoading extends BestSellersState {}
final class BestSellersSuccess extends BestSellersState {
  final List<Item> books;

  BestSellersSuccess(this.books);
}
final class BestSellersError extends BestSellersState {
  final String error;
  BestSellersError(this.error);
}
