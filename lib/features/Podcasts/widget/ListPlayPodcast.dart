import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/root/parse_route.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:techblog/core/constants/colors.dart';
import 'package:techblog/features/Podcasts/padcastPageController/padcastPageController.dart';
import 'package:techblog/model/model.dart';

class ListPlayPodcast extends StatelessWidget {
  final padcastListModel post;
  ListPlayPodcast({super.key, required this.post});
  final Padcastpagecontroller padcastpagecontroller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Obx(() {
        // محاسبه لیست اینجا انجام می‌شود
        final entries = padcastpagecontroller.getListPalyer(post.id!);
        // ignore: unused_local_variable
        var currentlyPlayingItem = padcastpagecontroller.playlistpadcast
            .firstWhereOrNull(
              (item) =>
                  item.padcastFileList ==
                  padcastpagecontroller.currentsAudio.value,
            );
        if (entries.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: entries.length,
          itemBuilder: (context, index) {
            final item = entries[index];
            return Padding(
              padding: const EdgeInsets.fromLTRB(0, 8, 20, 8),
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
                      GestureDetector(
                        onTap: () async {
                          // اصلاح شده: ارسال مسیر فایل صحیح
                          padcastpagecontroller.onItemTop(
                            item.padcastFileList!, // این احتمالا مسیر فایل است
                            index,
                          );
                        },
                        child: Text(
                          item.padcastFileNameList ??
                              "......", // این نام نمایشی است
                          style: TextStyle(
                            color:
                                currentlyPlayingItem?.padcastFileNameList ==
                                    item.padcastFileNameList
                                ? const Color.fromARGB(255, 1, 134, 18)
                                : Colors.black,
                            fontFamily: "dana",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 90,
                    child: Text(
                      item.choseTimeListPodacast ?? "00:00:00",
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: "dana",
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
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
