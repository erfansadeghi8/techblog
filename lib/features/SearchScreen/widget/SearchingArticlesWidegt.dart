import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:techblog/core/constants/app_sizes.dart';
import 'package:techblog/core/constants/colors.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/model/model.dart';

class SearchingArticlesWidegt extends StatelessWidget {
  // ignore: prefer_typing_uninitialized_variables, strict_top_level_inference
  final articles;
  const SearchingArticlesWidegt({super.key, this.articles});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      itemCount: articles.length,
      itemBuilder: (context, index) {
        final itemArticles = articles[index];
        return InkWell(
          onTap: () {
            final post = ListArticlesModal.formJson(itemArticles);
            Get.toNamed(AppRoutes.article, arguments: post);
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
                      image: AssetImage(itemArticles['imageArticles']),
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
                          itemArticles['titleArticles'],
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
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Text(
                            itemArticles['userNameArticles'],
                            style: TextStyle(
                              color: const Color.fromARGB(255, 116, 116, 116),
                              fontFamily: "dana",
                              fontSize: 14,
                              fontWeight: FontWeight.w300,
                            ),
                          ),

                          SizedBox(width: 10),

                          Text(
                            "بازدید ${itemArticles['visitArticles']}",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 109, 109, 109),
                              fontFamily: "dana",
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),

                          SizedBox(width: 25),

                          Text(
                            itemArticles['articleType']!,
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
    );
  }
}
