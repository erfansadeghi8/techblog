import 'package:flutter/material.dart';
import 'package:techblog/features/WritingPodcastsPage/widget/AddFilePodcast.dart';
import 'package:techblog/features/WritingPodcastsPage/widget/AddImagePodcast.dart';
import 'package:techblog/features/WritingPodcastsPage/widget/BottomNavigationBarPodcastNewWidget.dart';
import 'package:techblog/features/WritingPodcastsPage/widget/EditTitlePodcast.dart';
import 'package:techblog/features/WritingPodcastsPage/widget/PlayListPodcast.dart';
import 'package:techblog/features/WritingPodcastsPage/widget/ProfileUserPodcast.dart';
import 'package:techblog/features/WritingPodcastsPage/widget/TextTitlePodcast.dart';

// ignore: must_be_immutable
class WritingPodcastsPage extends StatelessWidget {
  const WritingPodcastsPage({super.key});

  // var controller = Get.find<Writingnewarticlespagescontroller>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AddImagePodcast(),
              SizedBox(height: 20),
              // ادیت عنوان پادست
              EditTitlePodcast(),
              SizedBox(height: 10),
              //متن ادیت شده برای عنوان پادکست
              TextTitlePodcast(),
              SizedBox(height: 20),
              // قسمت پرفایل
              ProfileUserPodcast(),
              SizedBox(height: 10),
              AddFilePodcast(),
              SizedBox(height: 20),
              PlayListPodcast(),
            ],
          ),
        ],
      ),

      //دکمه های تاید و انصراف
      bottomNavigationBar: BottomNavigationBarPodcastNewWidget(),
    );
  }
}
