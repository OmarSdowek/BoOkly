// DetailsBody.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bookly/core/theming/app_color.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../../core/theming/app_style.dart';
import '../../../../../../core/widgets/rate.dart';
import '../../../../data/model/books/books.dart';
import '../home_component/book_list_items.dart';
import 'Book_profile.dart';

class DetailsBody extends StatelessWidget {
  // هنا بتستقبل الـ book object مباشرة من الـ DetailsScreen
  final Item book;

  const DetailsBody({super.key, required this.book});

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: SingleChildScrollView(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 55, left: 324, right: 30),
              child: Icon(Icons.shopping_cart_outlined),
            ),
            SizedBox(height: 40.h),
            BookProfile(imageUrl: book.volumeInfo?.imageLinks?.thumbnail ?? 'https://via.placeholder.com/150'),
            const SizedBox(height: 42),
            Text(
              book.volumeInfo?.title ?? 'No Title',
              style: AppStyle().white30regular,
              textAlign: TextAlign.center,
            ),
            Text(
              book.volumeInfo?.authors?.first ?? "No Author",
              style: AppStyle().white18regular,
            ),
            SizedBox(height: 16.h),
            Rate(rate: book.volumeInfo?.maturityRating ?? '0'),
            SizedBox(height: 43.h),
            Container(
              width: 300.w,
              height: 50.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                color: AppColor.secondColor,
              ),
              child: Row(
                children: [
                  Container(
                    width: 150.w,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(16.r),bottomLeft: Radius.circular(16.r)),
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Text(
                        "${book.saleInfo?.listPrice?.amount.toString() ?? "0"}  €", style: AppStyle().white18bold.copyWith(color: Colors.black),),
                    ),
                  ),
                  InkWell(
                    onTap: () => _launchUrl(book.volumeInfo!.previewLink ?? "" ),
                    child: Container(
                      width: 150.w,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        color: AppColor.secondColor,
                      ),
                       child: Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Text("Pdf" , style: AppStyle().white18regular,),
                           SizedBox(width: 5.w,),
                           Icon (Icons.picture_as_pdf ),
                         ],
                       ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 50.h),
            Padding(
              padding: const EdgeInsets.only(left: 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text("You can also like", style: AppStyle().white15bold),
                ],
              ),
            ),
            SizedBox(height: 8.h,),
            BookListItems(height: 5.h,width: 70.w,sizedbox: 80.h,),
          ],
        ),
      ),
    );
  }
}
Future<void> _launchUrl(String url) async {
  final Uri _url = Uri.parse(url);
  if (!await launchUrl(_url)) {
    throw Exception('Could not launch $_url');
  }
}