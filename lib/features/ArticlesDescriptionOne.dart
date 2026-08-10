import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/route_manager.dart';
import 'package:html_editor_enhanced/html_editor.dart';
import 'package:techblog/features/WritingArticlesPage/WritingArticlesPageController/WritingArticlesPageController.dart';

// ignore: must_be_immutable
class ArticlecontenteditorOne extends StatelessWidget {
  ArticlecontenteditorOne({super.key});

  final HtmlEditorController controllerDescription = HtmlEditorController();

  var controllerArticlesNew = Get.put(WritingArticlesPageController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(100),
          child: Container(
            padding: const EdgeInsets.only(top: 40, right: 20, left: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 151, 120, 175),
                      borderRadius: BorderRadius.circular(1000),
                    ),
                    child: const Icon(
                      Icons.arrow_back,
                      size: 30,
                      color: Colors.white,
                    ),
                  ),
                ),
                Text(
                  "نوشتن / ادیت کردن مقاله ",
                  style: const TextStyle(
                    color: Color.fromARGB(255, 66, 4, 87),
                    fontFamily: "dana",
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              HtmlEditor(
                controller: controllerDescription,
                htmlEditorOptions: HtmlEditorOptions(
                  hint: "میتونی مقالت رو اینجا بنویسی ......!",
                  shouldEnsureVisible: true,
                  initialText:
                      controllerArticlesNew.articlesDescriptionOne.value,
                ),
                callbacks: Callbacks(
                  onChangeContent: (p0) {
                    controllerArticlesNew.articlesDescriptionOne.value =
                        p0 ?? "";
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
