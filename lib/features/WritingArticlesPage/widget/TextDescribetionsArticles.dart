import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:techblog/features/WritingArticlesPage/WritingArticlesPageController/WritingArticlesPageController.dart';

class TextDescribetionsArticles extends StatelessWidget {
  TextDescribetionsArticles({super.key});
  final WritingArticlesPageController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(25, 0, 18, 0),
      child: Obx(() {
        return Html(
          data: controller.articlesDescriptionOne.value,
          style: {
            "body": Style(
              fontFamily: "dana",
              color: Colors.black,
              fontSize: FontSize(16),
              fontWeight: FontWeight.w400,
            ),
          },
        );
      }),
    );
  }
}
