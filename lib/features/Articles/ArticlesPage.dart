// ignore: file_names
// ignore_for_file: must_be_immutable, unused_local_variable
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/core/constants/app_sizes.dart';
import 'package:techblog/features/Articles/ArticlesController/ArticlesController.dart';
import 'package:techblog/features/Articles/widgets/ImageArticlesTop.dart';
import 'package:techblog/features/Articles/widgets/descriptionArticles.dart';
import 'package:techblog/features/Articles/widgets/informationUserArticles.dart';
import 'package:techblog/features/Articles/widgets/listItemArticlesText.dart';
import 'package:techblog/features/Articles/widgets/textArticles.dart';
import 'package:techblog/features/Articles/widgets/textDownArticles.dart';
import 'package:techblog/features/PostLinkList/PostLinkListController/PostLinkListController.dart';
import 'package:techblog/model/model.dart';
import 'package:techblog/screens/HomeScreenPage/HomeScreen_controller/HomeScreenController.dart';

class ArticlesPage extends StatelessWidget {
  final ListArticlesModal post;

  ArticlesPage({super.key, required this.post});

  final Articlescontroller articlescontroller = Get.find();
  final Homescreencontroller homescreencontroller = Get.find();
  final PostLinkListController imagepostlinkcontroller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Obx(() {
          if (imagepostlinkcontroller.itemImageListModal.isEmpty &&
              articlescontroller.listItemArticles.isEmpty) {
            return SizedBox(
              width: double.infinity,
              height: AppSizes.height(context) / 1.3,
              child: const Center(child: CircularProgressIndicator()),
            );
          }
          return Column(
            children: [
              //image title
              ImageArticlesTop(post: post),
              //متن کوتا در مورد اون مقاله
              TextArticles(post: post),
              // قسمت زیر عکس که عکس و  اسم شخص و اخرین بازدید
              InformationUserArticles(post: post),
              //Desctiption Articles
              DescriptionArticles(description: post.articleDescriptionOne),
              // موضوعات  مربوط به مقاله مورد نطر
              ListItemArticlesText(post: post),
              //متن های مرتبط به اون
              TextDownArticles(post: post),
            ],
          );
        }),
      ),
    );
  }
}
