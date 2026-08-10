// ignore_for_file: file_names
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:techblog/features/WritingArticlesPage/WritingArticlesPageController/WritingArticlesPageController.dart';

class AddImageArticles extends StatelessWidget {
  AddImageArticles({super.key});
  final WritingArticlesPageController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        //عکس  پستر مقاله
        Obx(() {
          return controller.selectedImage.value == null
              ? Image.asset(
                  "assets/images/notFoundImage.jpg",
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                )
              : Image.file(
                  File(controller.selectedImage.value!.path!),
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                );
        }),
        // قراری دکمه روی عکس مقاله برای انتخاب عکس و تغییر عکس پستر مقاله
        Positioned(
          top: 255,
          left: 50,
          right: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 66, 4, 87),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(0),
                      bottomRight: Radius.circular(0),
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                ),
                onPressed: () async {
                  await controller.addImage();
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "اضافه کردن عکس",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 5),
                    Icon(Icons.add, color: Colors.white, size: 14),
                  ],
                ),
              ),
            ],
          ),
        ),
        //دکمه برگشت به عقب
        Positioned(
          top: 30,
          right: 20,
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.yellowAccent,
              borderRadius: BorderRadius.circular(50),
            ),
            child: InkWell(
              onTap: () => Get.back(),
              child: const Icon(
                CupertinoIcons.arrow_right,
                color: Color.fromARGB(255, 27, 27, 27),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
