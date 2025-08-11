// BookListItems.dart
import 'package:bookly/features/home_screen/ui/manger/all_books_cubit/all_books_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'book_item.dart';

class BookListItems extends StatelessWidget {
  final double? width;
  final double? height;
  final double? sizedbox;
  const BookListItems({super.key, this.width, this.height, this.sizedbox});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllBooksCubit, AllBooksState>(
      builder: (context, state) {
        if (state is AllBooksLoading) {
          return SizedBox(
            height:sizedbox ?? 240.h,
            child: const Center(child: CircularProgressIndicator()),
          );
        } else if (state is AllBooksSuccess) {
          final books = state.book;
          return SizedBox(
            height: 240.h,
            child: ListView.builder(
              padding: const EdgeInsets.only(left: 30),
              scrollDirection: Axis.horizontal,
              physics: const ClampingScrollPhysics(),
              itemCount: books.length,
              itemBuilder: (context, index) {
                return BookItem(
                  book: books[index],
                  width: width,
                  height: height,
                  // هنا مررنا الـ Item object كاملاً
                );
              },
            ),
          );
        } else if (state is AllBooksError) {
          return SizedBox(
            height: 240.h,
            child: Center(child: Text("Error: ${state.error}")),
          );
        }
        return SizedBox(
          height: 240.h,
          child: const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}