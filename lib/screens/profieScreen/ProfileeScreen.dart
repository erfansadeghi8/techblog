import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/core/Storage/storageService.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/core/widgets/borderItem.dart';
import 'package:techblog/screens/mainScreen/mainScreenController/main_controller.dart';
import 'package:techblog/screens/profieScreen/ProfileescreenController/profieScreenController.dart';

// ignore: must_be_immutable
class Profileescreen extends StatelessWidget {
  Profileescreen({super.key});
  final storage = StorageService();

  final Profiescreencontroller profileescreenController =
      Get.find<Profiescreencontroller>();
  final MainController controller = Get.find<MainController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(0, 80, 0, 0),
        child: Obx(() {
          if (!storage.isLoggedIn()) {
            return Column(
              children: [Center(child: CircularProgressIndicator())],
            );
          }
          return Column(
            children: [
              profileescreenController.listUser[0].urlImageProfile != null
                  ? Image.asset(
                      profileescreenController.listUser[0].urlImageProfile!,
                      height: 120,
                      width: 120,
                    )
                  : Image.asset(
                      "assets/images/porfile.png",
                      height: 120,
                      width: 120,
                    ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      CupertinoIcons.pen,
                      size: 30,
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                    Text(
                      "ویرایش عکس پروفایل",
                      style: TextStyle(
                        color: Colors.blue,
                        fontFamily: "dana",
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 60),
              Text(
                "${profileescreenController.listUser[0].name ?? ""} ${profileescreenController.listUser[0].family ?? ""}",
                style: TextStyle(
                  fontFamily: "dana",
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 66, 4, 87),
                ),
              ),
              Text(
                profileescreenController.listUser[0].email ?? "not email",
                style: TextStyle(
                  fontFamily: "dana",
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 50),
              borderitem(),
              SizedBox(height: 16),
              Text(
                "مقالات مورد علاقه من",
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: "dana",
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 16),
              borderitem(),
              SizedBox(height: 16),
              Text(
                "پادکست های مورد علاقه من",
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: "dana",
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 16),
              borderitem(),
              SizedBox(height: 16),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(16),
                  ),
                  elevation: 5,
                ),
                onPressed: () async {
                  await StorageService().removeToken();
                  await StorageService().removeUser();
                  Get.offAndToNamed(AppRoutes.mainscreen);
                  controller.changePage(0);
                },
                child: Text(
                  "خروج از حساب کاربری",
                  style: TextStyle(
                    color: Colors.black,
                    fontFamily: "dana",
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: 16),
            ],
          );
        }),
      ),
    );
  }
}
