import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/core/constants/colors.dart';
import 'package:techblog/screens/HomeScreenPage/HomeScreen_controller/HomeScreenController.dart';

class CategoryHomeScreen extends StatelessWidget {
  CategoryHomeScreen({super.key});
  final Homescreencontroller homescreencontroller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 50, 0, 50),
      child: Obx(() {
        if (homescreencontroller.categoryItemHome.isEmpty) {
          return CircularProgressIndicator();
        }
        return SizedBox(
          height: 48,
          //برای اینکه بتوان از  به تعداد اون مقدار لیست برام لیست اتوماتیک و مثل هم درست کنه   ListView.builder درست کردن
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: homescreencontroller.categoryItemHome.length,

            itemBuilder: (context, index) {
              // ignore: unused_local_variable
              final category = homescreencontroller.categoryItemHome[index];
              return Container(
                margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  // رنگ گرادیانت هر کدوم از اون تگ ها
                  gradient: LinearGradient(
                    colors: gradiantColors.listItemGradiant,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    // ایکون هشتک کنار متن ها
                    Icon(CupertinoIcons.number, color: Colors.white, size: 20),
                    const SizedBox(width: 10),
                    Text(
                      category.nameCategory ?? "",
                      //متن داخل اون لیست  کته گوری ها
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: "dana",
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
