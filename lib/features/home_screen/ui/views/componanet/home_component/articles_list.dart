import 'package:bookly/core/routing/name_routes.dart';
import 'package:bookly/features/home_screen/ui/manger/best_sellers_cubit/best_sellers_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'build_article_item.dart';

class ArticlesList extends StatelessWidget {
  const ArticlesList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BestSellersCubit, BestSellersState>(
      builder: (context, state) {
        if (state is BestSellersLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        else if (state is BestSellersSuccess) {
          final items = state.books;

          return ListView.builder(
            itemCount: items.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  final item = items[index];
                  Navigator.pushNamed(
                    context,
                    NameRoutes.Details,
                    arguments: item, // نرسل الـ Item مباشرة
                  );
                },

                child: BuildArticleItem(
                      book: items[index],
                ),
              );
            },
          );
        }
        else if (state is BestSellersError) {
          return Center(child: Text("Error: ${state.error}"));
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}