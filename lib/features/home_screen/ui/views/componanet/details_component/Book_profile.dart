// Book_profile.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookProfile extends StatelessWidget {
  final String imageUrl;


   BookProfile( {super.key, required this.imageUrl} );

  @override
  Widget build(BuildContext context) {
    return Container(
      width:  160.w,
      height:  224.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}