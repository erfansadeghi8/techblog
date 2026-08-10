import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:techblog/features/WritingArticlesPage/WritingArticlesPageController/WritingArticlesPageController.dart';

class TextTitleArticles extends StatelessWidget {
  TextTitleArticles({super.key});
  final WritingArticlesPageController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(25, 0, 25, 0),
      child: Obx(() {
        return Text(
          textAlign: TextAlign.right,
          controller.articleTitle.value,
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontFamily: "dana",
            fontWeight: FontWeight.w400,
          ),
        );
      }),
    );
  }
}
