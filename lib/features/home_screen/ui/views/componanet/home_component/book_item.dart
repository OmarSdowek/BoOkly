// BookItem.dart
import 'package:bookly/core/helper/extention_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/routing/name_routes.dart';
import '../../../../data/model/books/books.dart';

class BookItem extends StatelessWidget {
  final Item book; // هنا استقبلنا الـ Item object كاملًا
  final double? height;
  final double? width;
  BookItem({super.key, required this.book,  this.height,  this.width});

  @override
  Widget build(BuildContext context) {
    final imageUrl = book.volumeInfo?.imageLinks?.thumbnail ??
        'https://via.placeholder.com/150';

    return InkWell(
      onTap: () => context.pushName(
        NameRoutes.Details,
        arguments: book, // هنا مررنا الـ Item object كاملًا
      ),
      child: Padding(
        padding: const EdgeInsets.only(right: 10),
        child: Container(
          width: width ?? 150.w,
          height: height ??  224.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }
}