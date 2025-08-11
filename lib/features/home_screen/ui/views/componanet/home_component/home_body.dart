import 'package:bookly/core/theming/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/resource/asset_manger.dart';
import 'articles_list.dart';
import 'book_list_items.dart';

class HomeBody extends StatelessWidget {

  const HomeBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // Top Bar
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 55, left: 30, right: 30),
            child: Row(
              children: [
                Image.asset(Assetimages.mainLogo2),
                const Spacer(),
                Icon(Icons.search, size: 25.sp),
              ],
            ),
          ),
        ),

        SliverToBoxAdapter(child: SizedBox(height: 47.h)),

        // Horizontal Books List
        SliverToBoxAdapter(child: BookListItems()),
        SliverToBoxAdapter(child: SizedBox(height: 50.h)),

        // Best Seller Title
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(left: 30),
            child: Text("Best Seller", style: AppStyle().white18bold),
          ),
        ),

        SliverToBoxAdapter(child: SizedBox(height: 21.h)),

        // Vertical Best Seller List
        SliverToBoxAdapter(child: ArticlesList()),
      ],
    );
  }
}
