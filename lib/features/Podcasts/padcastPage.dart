import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/features/Podcasts/padcastPageController/padcastPageController.dart';
import 'package:techblog/features/Podcasts/widget/InfromationUser.dart';
import 'package:techblog/features/Podcasts/widget/ListPlayPodcast.dart';
import 'package:techblog/features/Podcasts/widget/NamePodcast.dart';
import 'package:techblog/features/Podcasts/widget/SliderPodcast.dart';
import 'package:techblog/features/Podcasts/widget/stackForHeaderImage.dart';
import 'package:techblog/model/model.dart';

class PadcastPage extends StatelessWidget {
  final padcastListModel post;
  // ignore: prefer_const_constructors_in_immutables
  PadcastPage({super.key, required this.post});

  final Padcastpagecontroller padcastpagecontroller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (padcastpagecontroller.playlistpadcast.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return Stack(
          children: [
            Column(
              children: [
                StackForHeaderImage(post: post),
                NamePodcast(post: post),
                InfromationUser(post: post),
                ListPlayPodcast(post: post),
              ],
            ),
            SliderPodcast(post: post),
          ],
        );
      }),
    );
  }
}
