import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:techblog/core/constants/app_sizes.dart';
import 'package:techblog/core/constants/colors.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/core/utils/image_helper.dart';
import 'package:techblog/features/Articles/ArticlesController/ArticlesController.dart';
import 'package:techblog/features/PostLinkList/PostLinkListController/PostLinkListController.dart';
import 'package:techblog/model/model.dart';
import 'package:techblog/screens/HomeScreenPage/HomeScreen_controller/HomeScreenController.dart';

// ignore: must_be_immutable
class Imagelinkonearticles extends StatelessWidget {
  final ListArticlesModal post;
  Imagelinkonearticles({super.key, required this.post});
  Articlescontroller articlescontroller = Get.find();
  Homescreencontroller homescreencontroller = Get.find();
  final PostLinkListController imagepostlinkcontroller = Get.find();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260,
      //لیست مربوط به  مقاله ها
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: imagepostlinkcontroller.itemImageListModal.length,
        itemBuilder: (context, index) {
          final post = imagepostlinkcontroller.itemImageListModal[index];
          return InkWell(
            borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
            onTap: () {
              Get.toNamed(AppRoutes.postlinkpage, arguments: post);
            },
            child: Container(
              width: 180,
              margin: const EdgeInsets.fromLTRB(5, 20, 20, 10),
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 180,
                        height: 180,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          // عکس بر موبوط به مقاله
                          image: DecorationImage(
                            image: post.imageItemList != null
                                ? ImageHelper.getImage(post.imageItemList!)
                                : const AssetImage(
                                    "assets/images/notFoundImage.jpg",
                                  ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      // پوزیشن  قرار گیری مربوط به همون عکس
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              AppSizes.radiusLarge,
                            ),
                            // گرادیانت روی عکس  مربوط به مقاله ها
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: gradiantColors.stackimagegradiant,
                            ),
                          ),
                        ),
                      ),
                      // قرار گیری   کجای متن روی عکس
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // اسم اون خشصی که مربوط به مقاله است
                            Text(
                              post.userItemList ?? "",
                              style: TextStyle(color: Colors.white),
                            ),
                            //مقدار لایک برای هر مقاله
                            Text(
                              "${post.likeitemList ?? ""} like",
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Center(
                    // متن  مقاله مورد نظر
                    child: Text(
                      post.titleItemList ?? "",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: "dana",
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
