import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/instance_manager.dart';
import 'package:techblog/core/constants/colors.dart';
import 'package:techblog/features/WritingPodcastsPage/WritingPodcastsPageController/WritingPodcastPageController.dart';

class PlayListPodcast extends StatelessWidget {
  PlayListPodcast({super.key});
  final WritingPodcastsPageController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Obx(() {
        if (controller.playListPodcast.isEmpty) {
          Text(
            "",
            style: TextStyle(
              color: Colors.black,
              fontFamily: "dana",
              fontSize: 25,
            ),
          );
        }
        return ListView.builder(
          itemCount: controller.playListPodcast.length,
          itemBuilder: (context, index) {
            final item = controller.playListPodcast[index];
            return Padding(
              padding: const EdgeInsets.fromLTRB(25, 8, 20, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        CupertinoIcons.mic_fill,
                        color: ColorsItem.titleTextColor,
                        size: 30,
                      ),
                      SizedBox(width: 10),
                      Text(
                        item.padcastFileNameList!, // این نام نمایشی است
                        style: TextStyle(
                          color: Colors.black,
                          fontFamily: "dana",
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    item.choseTimeListPodacast != null
                        ? item.choseTimeListPodacast!
                        : "00:00:00",
                    style: TextStyle(
                      color: Colors.black,
                      fontFamily: "dana",
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
