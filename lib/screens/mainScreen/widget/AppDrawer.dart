import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:share_plus/share_plus.dart';
import 'package:techblog/core/Storage/storageService.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/screens/mainScreen/mainScreenController/main_controller.dart';

// ignore: must_be_immutable
class AppDrawer extends StatelessWidget {
  var controller = Get.find<MainController>();
  final storage = StorageService();
  AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        DrawerHeader(
          decoration: BoxDecoration(color: Colors.amber),
          child: Center(
            child: Image.asset(
              'assets/images/logo.png',
              width: 150,
              height: 150,
              fit: BoxFit.contain,
            ),
          ),
        ),
        //تگ خانه
        ListTile(
          leading: Icon(CupertinoIcons.home),
          title: Text("خانه "),
          onTap: () {
            controller.changePage(0);
          },
        ),
        //خط بین تگ ها
        Divider(
          thickness: 3,
          indent: MediaQuery.of(context).size.width * 0.05,
          endIndent: MediaQuery.of(context).size.width * 0.05,
        ),
        //پنل کاربردی
        ListTile(
          leading: Icon(CupertinoIcons.profile_circled),
          title: Text("پرفایل کاربری "),
          onTap: () {
            if (storage.isLoggedIn()) {
              controller.changePage(1);
            } else {
              Get.toNamed(AppRoutes.loging);
            }
          },
        ),
        //خط بین تگ ها
        Divider(
          thickness: 3,
          indent: MediaQuery.of(context).size.width * 0.05,
          endIndent: MediaQuery.of(context).size.width * 0.05,
        ),
        //اشتراک گذاری
        ListTile(
          leading: Icon(CupertinoIcons.profile_circled),
          title: Text("اشتراک گذاری"),
          onTap: () async {
            await SharePlus.instance.share(
              ShareParams(
                text:
                    "تک بلاگ یک پلتفرم برای به اشتراک گذاری دانش در حوزه تکنولوژی است. اگر شما هم یک گیک تکنولوژی هستید و دوست دارید دونسته هاتون رو با بقیه به اشتراک بذارید، تک بلاگ بهترین مکان برای شماست! https://youtube.com",
              ),
            );
          },
        ),
        //خط بین تگ ها
        Divider(
          thickness: 3,
          indent: MediaQuery.of(context).size.width * 0.05,
          endIndent: MediaQuery.of(context).size.width * 0.05,
        ),
        // در باره تگ بلاگ
        ListTile(
          leading: Icon(CupertinoIcons.info),
          title: Text("درباره تک بلاگ"),
          onTap: () {},
        ),
        //خط بین تگ ها
        Divider(
          thickness: 3,
          indent: MediaQuery.of(context).size.width * 0.05,
          endIndent: MediaQuery.of(context).size.width * 0.05,
        ),
        //گیت هاپ
        ListTile(
          leading: Icon(CupertinoIcons.grid_circle),
          title: Text("تک بلاگ در گیت هاب "),
          onTap: () async {
            await controller.myLaunchUrl("https://github.com/erfansadeghi8");
          },
        ),
        //خط بین تگ ها
        Divider(
          thickness: 3,
          indent: MediaQuery.of(context).size.width * 0.05,
          endIndent: MediaQuery.of(context).size.width * 0.05,
        ),
      ],
    );
  }
}
