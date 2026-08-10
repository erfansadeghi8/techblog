// ignore_for_file: file_names
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/route_manager.dart';
import 'package:techblog/features/WritingArticlesPage/WritingArticlesPageController/WritingArticlesPageController.dart';

class BottomNavigationBarArticlesNewWidget extends StatelessWidget {
  BottomNavigationBarArticlesNewWidget({super.key});
  final WritingArticlesPageController controller = Get.find();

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
                if (controller.formkeytypeArticles.currentState!.validate()) {
                  await controller.postListArticlesNew();
                  Get.back();
                  Get.back();
                  Get.snackbar(
                    "موفقیت",
                    "مقاله با موفقیت ارسال شد",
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
              onPressed: () async {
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
