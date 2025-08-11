// DetailsScreen.dart

import 'package:flutter/material.dart';
import '../../data/model/books/books.dart';
import 'componanet/details_component/details_body.dart';

class DetailsScreen extends StatelessWidget {
  final Item book;

  const DetailsScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DetailsBody(book: book), // هنا بتمرر الـ book object للـ DetailsBody
    );
  }
}