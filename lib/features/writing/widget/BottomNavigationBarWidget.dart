import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/features/writing/writingController/WritingController.dart';

class BottomNavigationBarWidget extends StatelessWidget {
  BottomNavigationBarWidget({super.key});
  final WritingController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Padding(
        padding: const EdgeInsets.fromLTRB(50, 10, 50, 40),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromARGB(255, 66, 4, 87),
            padding: EdgeInsets.symmetric(horizontal: 35, vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(8),
            ),
            elevation: 5,
          ),
          onPressed: () {
            if (controller.data["type"] == "Articles") {
              Get.toNamed(AppRoutes.newArticle);
            }
            if (controller.data["type"] == "Padcasts") {
              Get.toNamed(AppRoutes.newPodcast);
            }
          },
          child: Text(
            "بریم برای نوشتن یه ${controller.data["title"]} باحال ",
            style: TextStyle(
              color: Colors.white,
              fontFamily: "dana",
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    });
  }
}
