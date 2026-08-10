import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/features/WritingPodcastsPage/WritingPodcastsPageController/WritingPodcastPageController.dart';
import 'package:techblog/features/writing/writingController/WritingController.dart';

// ignore: must_be_immutable
class BottomNavigationBarPodcastNewWidget extends StatelessWidget {
  BottomNavigationBarPodcastNewWidget({super.key});
  final WritingPodcastsPageController controller = Get.find();
  var controllerwriting = Get.put(WritingController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          // crossAxisAlignment: CrossAxisAlignment.,
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 64, 4, 87),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 5,
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 50),
              ),
              onPressed: () async {
                if (controller.selectedImage.value == null ||
                    controller.editPodcastTitle.text.isEmpty ||
                    controller.playListPodcast.isEmpty) {
                  Get.snackbar(
                    "خطا",
                    "لطفاً تمام فیلد ها را پر کنید",
                    backgroundColor: Colors.redAccent,
                    snackPosition: SnackPosition.TOP,
                  );
                } else {
                  await controller.postNewPodcasts();
                  Get.back();
                  Get.snackbar(
                    "موفقیت",
                    "پادکست با موفقیت ارسال شد",
                    backgroundColor: Colors.greenAccent,
                    snackPosition: SnackPosition.TOP,
                  );
                }
              },
              child: Text(
                "تایید",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: "dana",
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(width: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 112, 112, 112),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 5,
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 50),
              ),
              onPressed: () {
                Get.back();
              },
              child: Text(
                "انصراف",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: "dana",
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
