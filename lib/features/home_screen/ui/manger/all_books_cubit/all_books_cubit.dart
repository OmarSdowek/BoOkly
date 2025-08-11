import 'package:bloc/bloc.dart';
import 'package:bookly/features/home_screen/data/model/books/books.dart';
import 'package:bookly/features/home_screen/data/repo/home_repo.dart';
import 'package:meta/meta.dart';

part 'all_books_state.dart';

class AllBooksCubit extends Cubit<AllBooksState> {
  final HomeRepo homeRepo;

  AllBooksCubit(this.homeRepo) : super(AllBooksInitial());

  Future getAllbooks() async {
    emit(AllBooksLoading());
     final data = await homeRepo.FetchAllBooks();
     data.fold((error){
       emit(AllBooksError(error));
     }, (books){
       emit(AllBooksSuccess(books));
     }
     );
  }

}
