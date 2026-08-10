// ignore_for_file: file_names
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/features/PostLinkList/PostLinkList.dart';
import 'package:techblog/features/PostLinkList/PostLinkListController/PostLinkListController.dart';
import 'package:techblog/screens/HomeScreenPage/HomeScreen_controller/HomeScreenController.dart';
import 'package:techblog/screens/HomeScreenPage/widget/CategoryHomeScreen.dart';
import 'package:techblog/screens/HomeScreenPage/widget/ImgaeViewListPadcastPage.dart';
import 'package:techblog/screens/HomeScreenPage/widget/Poster.dart';
import 'package:techblog/screens/HomeScreenPage/widget/ViewArticles.dart';
import 'package:techblog/screens/HomeScreenPage/widget/ViewPadcasts.dart';

// ignore: must_be_immutable
class Homescreen extends StatelessWidget {
  Homescreen({super.key});

  final Homescreencontroller homescreencontroller = Get.find();
  var postlinlistkcontroller = Get.find<PostLinkListController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(0, 20, 0, 20),
        child: RefreshIndicator(
          onRefresh: homescreencontroller.refreshData,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Poster(),
                CategoryHomeScreen(),
                ViewArticles(),
                PostLinkList(),
                ViewPadcasts(),
                ImgaeViewListPadcastPage(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
