import 'package:flutter/material.dart';
import 'package:techblog/features/listArticles/widget/AppbarListArticles.dart';
import 'package:techblog/features/listArticles/widget/ListArticlesWidegt.dart';

// ignore: must_be_immutable
class Listarticles extends StatelessWidget {
  const Listarticles({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(25, 40, 25, 0),
        child: Column(children: [AppbarListArticles(), ListArticlesWidegt()]),
      ),
    );
  }
}
