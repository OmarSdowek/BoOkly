import 'package:bloc/bloc.dart';
import 'package:bookly/features/home_screen/data/model/books/books.dart';
import 'package:bookly/features/home_screen/data/repo/home_repo.dart';
import 'package:meta/meta.dart';

part 'best_sellers_state.dart';

class BestSellersCubit extends Cubit<BestSellersState> {
  final HomeRepo homerepo;

  BestSellersCubit(this.homerepo) : super(BestSellersInitial());

  Future getBestSellers() async {
    emit(BestSellersLoading());
    final data = await homerepo.FetchBestSellerBooks();
    data.fold((error){
      emit(BestSellersError(error));
    }, (books){
      emit(BestSellersSuccess(books));
    });
  }
}
