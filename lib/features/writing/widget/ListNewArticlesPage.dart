import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/core/constants/app_sizes.dart';
import 'package:techblog/core/constants/colors.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/core/utils/image_helper.dart';
import 'package:techblog/features/ListArticles/ListArticlesController/ListArticlesController.dart';
import 'package:techblog/features/writing/writingController/WritingController.dart';

class ListNewArticlesPage extends StatelessWidget {
  ListNewArticlesPage({super.key});

  final ListarticlesController listarticlescontroller = Get.find();
  final WritingController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return RefreshIndicator(
        onRefresh: controller.refreshWritingArticleNewPage,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: AppSizes.height(context) / 1.40,
                child: ListView.builder(
                  itemCount: controller.dataArticles.length,
                  itemBuilder: (context, index) {
                    // ignore: unused_local_variable

                    final itemArticles = controller.dataArticles[index];
                    return InkWell(
                      onTap: () {
                        Get.toNamed(AppRoutes.article, arguments: itemArticles);
                      },
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(0, 8, 0, 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                image: DecorationImage(
                                  image: ImageHelper.getImage(
                                    itemArticles.imageArticles,
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(0, 4, 0, 8),
                              child: Column(
                                children: [
                                  SizedBox(
                                    width: AppSizes.width(context) / 1.68,
                                    child: Text(
                                      itemArticles.titleArticles!,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontFamily: "dana",
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),

                                  SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,

                                    children: [
                                      Text(
                                        itemArticles.userNameArticles!,
                                        style: TextStyle(
                                          color: const Color.fromARGB(
                                            255,
                                            116,
                                            116,
                                            116,
                                          ),
                                          fontFamily: "dana",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),

                                      SizedBox(width: 10),

                                      Text(
                                        "بازدید ${itemArticles.visitArticles}",
                                        style: TextStyle(
                                          color: const Color.fromARGB(
                                            255,
                                            109,
                                            109,
                                            109,
                                          ),
                                          fontFamily: "dana",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),

                                      SizedBox(width: 25),

                                      Text(
                                        itemArticles.articlesType!,
                                        style: TextStyle(
                                          color: ColorsItem.titleTextColor,
                                          fontFamily: "dana",
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
