import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:techblog/core/Storage/storageService.dart';
import 'package:techblog/core/constants/app_sizes.dart';
import 'package:techblog/core/constants/colors.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/screens/HomeScreenPage/HomeScreen.dart';
import 'package:techblog/model/ShomodalWriting/ShowModalWriting.dart';
import 'package:techblog/screens/mainScreen/mainScreenController/main_controller.dart';
import 'package:techblog/screens/profieScreen/ProfileeScreen.dart';

// ignore: must_be_immutable
class Navbarhome extends StatelessWidget {
  final storage = StorageService();
  var controller = Get.find<MainController>();
  List<Widget> pages = [Homescreen(), Profileescreen()];

  Navbarhome({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Stack(
        children: [
          pages[controller.selectedIndex.value],
          // نوبار معلق
          Positioned(
            left: 0,
            right: 0,
            bottom: 16,
            // کانتینر نوبار که با گرادیانت و سایه طراحی شده و شامل ایکون های خانه، نوشتن مقاله و پروفایل هست که با توجه به ایندکس انتخاب شده رنگشون تغییر میکنه
            child: Center(
              child: Container(
                width: AppSizes.width(context) / 1.1,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    colors: gradiantColors.navbarAppGradiant,
                  ),
                  boxShadow: [
                    BoxShadow(
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 20,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                //لیست ایکون های نوبار پایین که با توجه به ایندکس انتخاب شده رنگشون تغییر میکنه
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    //ایکون پروفایل
                    GestureDetector(
                      onTap: () {
                        if (storage.isLoggedIn()) {
                          controller.changePage(1);
                        } else {
                          Get.toNamed(AppRoutes.loging);
                        }
                      },
                      child: Icon(
                        CupertinoIcons.profile_circled,
                        color: controller.selectedIndex.value == 1
                            ? const Color.fromARGB(255, 0, 255, 8)
                            : Colors.white,
                        size: 30,
                      ),
                    ),
                    //ایکون نوشتن مقاله که برای کاربران لاگین شده میتونه به صفحه نوشتن مقاله بره و برای کاربران غیر لاگین شده مودال نمایش بده
                    GestureDetector(
                      onTap: () {
                        if (storage.isLoggedIn()) {
                          Get.bottomSheet(
                            ShowModalWriting(),
                            isScrollControlled: true,
                          );
                        } else {
                          Get.toNamed(AppRoutes.signup);
                        }
                      },
                      child: Image.asset(
                        'assets/images/w.png',
                        width: 30,
                        height: 30,
                        color: Colors.white,
                      ),
                    ),
                    //ایکون خانه
                    GestureDetector(
                      onTap: () {
                        controller.changePage(0);
                      },
                      child: Icon(
                        CupertinoIcons.home,
                        color: controller.selectedIndex.value == 0
                            ? const Color.fromARGB(255, 0, 255, 8)
                            : Colors.white,
                        size: 30,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
