// ignore_for_file: file_names
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:techblog/core/constants/colors.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/core/utils/image_helper.dart';
import 'package:techblog/features/PostLinkList/PostLinkListController/PostLinkListController.dart';

// ignore: must_be_immutable
class PostLinkList extends StatelessWidget {
  PostLinkList({super.key});
  var postlinlistkcontroller = Get.find<PostLinkListController>();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 260,
      child: Obx(() {
        if (postlinlistkcontroller.itemImageListModal.isEmpty) {
          return Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: postlinlistkcontroller.itemImageListModal.length,
          itemBuilder: (context, index) {
            final post = postlinlistkcontroller.itemImageListModal[index];
            return InkWell(
              borderRadius: BorderRadius.circular(20),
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
                              image: ImageHelper.getImage(
                                "${post.imageItemList}",
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        // پوزیشن  قرار گیری مربوط به همون عکس
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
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
                                post.userItemList!,
                                style: TextStyle(color: Colors.white),
                              ),
                              //مقدار لایک برای هر مقاله
                              Text(
                                "${post.likeitemList} like",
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
                        post.titleItemList!,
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
        );
      }),
    );
  }
}
