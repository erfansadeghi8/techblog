import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/features/SearchScreen/SearchingPodcastWidegt.dart';
import 'package:techblog/features/SearchScreen/searchScreenController/searchScreenController.dart';
import 'package:techblog/features/SearchScreen/widget/AppBarSearch.dart';
import 'package:techblog/features/SearchScreen/widget/SearchingArticlesWidegt.dart';
import 'package:techblog/features/SearchScreen/widget/SearchingForm.dart';

// ignore: must_be_immutable
class Searchscreen extends StatelessWidget {
  Searchscreen({super.key});

  final Searchscreencontroller searchScreenController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppBarSearch(),
            SearchingForm(),
            Obx(() {
              final searchText = searchScreenController
                  .controlerSearchScreenText
                  .text
                  .trim();

              final padcast = searchText.isEmpty
                  ? []
                  : searchScreenController.searchdata
                        .where((item) => item.containsKey('namePadcast'))
                        .toList();

              final articles = searchText.isEmpty
                  ? []
                  : searchScreenController.searchdata
                        .where((item) => item.containsKey('titleArticles'))
                        .toList();
              if (searchScreenController.searchdata.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }
              return Padding(
                padding: const EdgeInsets.fromLTRB(30, 0, 30, 0),
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      if (padcast.isNotEmpty)
                        SearchingPodcastWidegt(padcast: padcast),
                      if (articles.isNotEmpty)
                        SearchingArticlesWidegt(articles: articles),
                      if (searchText.isEmpty)
                        Text(
                          "چیزی یافت نشد :(",
                          style: TextStyle(
                            fontFamily: "dana",
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.redAccent,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
