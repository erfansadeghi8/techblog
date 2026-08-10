import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:techblog/core/constants/strings.dart';
import 'package:techblog/features/WritingPodcastsPage/WritingPodcastsPageController/WritingPodcastPageController.dart';

class EditTitlePodcast extends StatelessWidget {
  EditTitlePodcast({super.key});
  final WritingPodcastsPageController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 10, 20, 0),
      child: InkWell(
        onTap: () {
          edtiTitlePodcasts();
        },
        child: Row(
          children: [
            SvgPicture.string(
              listSvg.svgPen,
              width: 20,
              height: 20,
              // ignore: deprecated_member_use
              color: Color.fromARGB(255, 40, 107, 184),
            ),
            SizedBox(width: 10),
            Text(
              "ویرایش عنوان پادکست",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 40, 107, 184),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void edtiTitlePodcasts() {
    Get.defaultDialog(
      title: "ویرایش عنوان پادکست",
      content: TextField(
        style: TextStyle(color: Colors.black, fontSize: 14, fontFamily: "dana"),
        controller: controller.editPodcastTitle,
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      textCancel: "انصراف",
      textConfirm: "تایید",
      onConfirm: () {
        controller.editPodcastTitle.text.isNotEmpty
            ? controller.podcastTitle.value = controller.editPodcastTitle.text
            : controller.podcastTitle.value = controller.podcastTitle.value;
        Get.back();
      },
    );
  }
}
