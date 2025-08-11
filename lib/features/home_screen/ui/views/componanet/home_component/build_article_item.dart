import 'package:bookly/core/helper/extention_navigation.dart';
import 'package:bookly/core/routing/name_routes.dart';
import 'package:bookly/core/widgets/price_and_rate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/theming/app_style.dart';
import '../../../../data/model/books/books.dart';

class BuildArticleItem extends StatelessWidget {
   final Item book;

  const BuildArticleItem({
    super.key,
   required this.book
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w),
      child: InkWell(
        onTap: () => context.pushName(NameRoutes.Details , arguments: book ),
        child: Container(
          width: 295.w,
          height: 150.h,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Book Image
              Container(
                height: 120.h,
                width: 75.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  image: DecorationImage(
                    image: NetworkImage(book.volumeInfo?.imageLinks?.thumbnail as String ?? ""),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: 20.w),
              // Book Info
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.volumeInfo?.title as String,
                      style: AppStyle().white20regular,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 9.h),
                    Text(
                      "${book.volumeInfo?.authors?.first ?? "no author"}",
                      style: AppStyle().white14regular,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 15.h),
                    PriceAndRate(
                      rate: "3.8",
                      price: book.saleInfo?.listPrice?.amount.toString() ?? "0",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}












