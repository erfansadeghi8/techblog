import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:techblog/core/Storage/storageService.dart';
import 'package:techblog/core/constants/app_sizes.dart';
import 'package:techblog/core/utils/image_helper.dart';
import 'package:techblog/features/Podcasts/padcastPageController/padcastPageController.dart';
import 'package:techblog/model/model.dart';

// ignore: must_be_immutable
class StackForHeaderImage extends StatelessWidget {
  final padcastListModel post;
  StackForHeaderImage({super.key, required this.post});
  final Padcastpagecontroller padcastpagecontroller = Get.find();
  var storage = StorageService();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image(
          image: ImageHelper.getImage(post.imageUrlPadcast),
          fit: BoxFit.cover,
          width: double.infinity,
          height: 300,
        ),
        Positioned(
          top: 30,
          left: 0,
          right: 0,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    width: 35,
                    height: 35,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.amber,
                    ),
                    child: Icon(
                      CupertinoIcons.arrow_right,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                  ),
                ),
                SizedBox(width: AppSizes.width(context) / 2),
                Image.asset("assets/images/save.png", width: 20, height: 20),
                SizedBox(width: 20),
                Image.asset("assets/images/share.png", width: 20, height: 20),
                SizedBox(width: 20),

                Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: InkWell(
                    onTap: () {
                      if (!storage.isLoggedIn()) {
                        Get.snackbar(
                          "اخطار",
                          "لطفاا اول ثبت نام یا لاگین کیند ",
                          backgroundColor: Colors.yellowAccent,
                          snackStyle: SnackStyle.FLOATING,
                          colorText: const Color.fromARGB(255, 5, 5, 5),
                        );
                        return;
                      } else {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              backgroundColor: Colors.pink,
                              title: const Text(
                                "حذف کردن پادکست ",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontFamily: "dana",
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              content: const Text(
                                "آیا از حذف پادکست اطمینان دارید؟",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontFamily: "dana",
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              actions: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    TextButton(
                                      style: TextButton.styleFrom(
                                        backgroundColor: Colors.white,
                                      ),
                                      onPressed: () {
                                        Get.back();
                                      },
                                      child: Text(
                                        "خیر",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontFamily: "dana",
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 20),
                                    TextButton(
                                      style: TextButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        foregroundColor: Colors.red,
                                      ),
                                      onPressed: () async {
                                        await padcastpagecontroller
                                            .deletePodcast(
                                              post.id,
                                              post.userId,
                                            );
                                      },
                                      child: Text(
                                        "بله",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontFamily: "dana",
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        );
                      }
                    },
                    child: Icon(
                      Icons.delete,
                      color: const Color.fromARGB(255, 255, 0, 0),
                      size: 23,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
