import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:techblog/core/constants/app_sizes.dart';
import 'package:techblog/features/Articles/ArticlesController/ArticlesController.dart';
import 'package:techblog/model/model.dart';
import 'package:techblog/screens/HomeScreenPage/HomeScreen_controller/HomeScreenController.dart';

// ignore: must_be_immutable
class ListItemArticlesText extends StatelessWidget {
  final ListArticlesModal post;
  ListItemArticlesText({super.key, required this.post});
  Articlescontroller articlescontroller = Get.find();
  Homescreencontroller homescreencontroller = Get.find();

  @override
  Widget build(BuildContext context) {
    articlescontroller.getCategoryArticles(post.id);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 30, 20, 30),
      child: SizedBox(
        width: double.infinity,
        height: 40,
        child: Obx(() {
          return ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: articlescontroller.listCategory.length,
            itemBuilder: (context, index) {
              final data = articlescontroller.listCategory[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Container(
                  width: 140,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
                    color: const Color.fromARGB(255, 0, 0, 0),
                  ),
                  child: Center(
                    child: Text(
                      data["nameCategory"] ?? "",
                      style: TextStyle(
                        fontFamily: "dana",
                        fontSize: AppSizes.fontLG,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
