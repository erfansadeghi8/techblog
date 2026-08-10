import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:techblog/core/constants/app_sizes.dart';
import 'package:techblog/core/constants/colors.dart';
import 'package:techblog/core/utils/dateHelper.dart';
import 'package:techblog/core/utils/image_helper.dart';
import 'package:techblog/screens/HomeScreenPage/HomeScreen_controller/HomeScreenController.dart';

class Poster extends StatelessWidget {
  Poster({super.key});
  final Homescreencontroller homescreencontroller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (homescreencontroller.listPostsHomeScreen.isEmpty) {
        return CircularProgressIndicator();
      }
      return CarouselSlider.builder(
        itemCount: homescreencontroller.listPostsHomeScreen.length,
        itemBuilder: (context, index, realIndex) {
          // تعریف متغر برای پستری که از API مگپیریم
          final post = homescreencontroller.listPostsHomeScreen[index];

          return Stack(
            alignment: Alignment.center,
            children: [
              // عکس
              Container(
                width: AppSizes.width(context) / 1.18,
                height: AppSizes.height(context) / 4.20,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  //قرار گیری عکس پستر
                  image: DecorationImage(
                    image: ImageHelper.getImage("${post.imagePosts}"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // گرادیانت
              Container(
                width: AppSizes.width(context) / 1.18,
                height: AppSizes.height(context) / 4.20,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: gradiantColors.titileImageHomegradint,
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),

              // نویسنده و لایک
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                top: 80,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // تاریخ  و اسم اون شخص مربوط به پستر
                    Text(
                      "${post.nameUserPosts} - ${timeAgo(post.datePosts!)}",
                      style: const TextStyle(
                        fontFamily: "dana",
                        fontSize: 14,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    // تعداد لایک اون پستر
                    Text(
                      "like ${post.amountOfLike}",
                      style: const TextStyle(
                        fontFamily: "dana",
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              // عنوان
              Positioned(
                bottom: 20,
                //تایتل پستر
                child: Text(
                  post.titlePosts ?? "",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: "dana",
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          );
        },
        options: CarouselOptions(
          height: AppSizes.height(context) / 4.20,
          autoPlay: true, // 🔥 اتوماتیک
          autoPlayInterval: const Duration(seconds: 10),
          autoPlayAnimationDuration: const Duration(milliseconds: 800),
          enlargeCenterPage: true,
          viewportFraction: 0.9,
        ),
      );
    });
  }
}
