import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:techblog/features/WritingArticlesPage/WritingArticlesPageController/WritingArticlesPageController.dart';
import 'package:techblog/features/WritingArticlesPage/widget/AddImageArticles.dart';
import 'package:techblog/features/WritingArticlesPage/widget/BottomNavigationBarArticlesNewWidget.dart';
import 'package:techblog/features/WritingArticlesPage/widget/ChoseCategoryArticles.dart';
import 'package:techblog/features/WritingArticlesPage/widget/ChoseTypeArticles.dart';
import 'package:techblog/features/WritingArticlesPage/widget/EditDescribetionsArticles.dart';
import 'package:techblog/features/WritingArticlesPage/widget/EditTitleArticles.dart';
import 'package:techblog/features/WritingArticlesPage/widget/ProfileUserArticles.dart';
import 'package:techblog/features/WritingArticlesPage/widget/ShowCategoryArticles.dart';
import 'package:techblog/features/WritingArticlesPage/widget/TextDescribetionsArticles.dart';
import 'package:techblog/features/WritingArticlesPage/widget/TextTitleArticles.dart';

// ignore: must_be_immutable
class WritingArticlesPage extends StatelessWidget {
  WritingArticlesPage({super.key});

  var controller = Get.find<WritingArticlesPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AddImageArticles(),
                SizedBox(height: 20),
                // ادیت عنوان مقاله
                EditTitleArticles(),
                SizedBox(height: 10),
                //متن ادیت شده برای عنوان مقاله
                TextTitleArticles(),
                SizedBox(height: 20),
                // قسمت پرفایل
                ProfileUserArticles(),
                SizedBox(height: 10),
                //ادیت متن اول مقاله
                EditDescribetionsArticles(),
                SizedBox(height: 10),
                //متن ادیت شده اول
                TextDescribetionsArticles(),
                SizedBox(height: 10),
                // انتخاب دسته بندی مقاله
                ChoseCategoryArticles(),
                //نمایش موارد انتخاب شده category
                ShowCategoryArticles(),
                //انتخاب تایپ مقاله یا موضوع مقاله
                ChoseTypeArticles(),
              ],
            ),
          ),
        ],
      ),

      //دکمه های تاید و انصراف
      bottomNavigationBar: BottomNavigationBarArticlesNewWidget(),
    );
  }
}
