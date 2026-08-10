import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:techblog/core/constants/app_sizes.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/core/utils/image_helper.dart';
import 'package:techblog/features/ListPodcast/ListPodcastController/ListPadcastController.dart'
    show ListpadcastController;

class ListPadcastsWidegt extends StatelessWidget {
  ListPadcastsWidegt({super.key});

  final ListpadcastController listpadcastcontroller = Get.find();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.height(context) / 1.16,
      child: Obx(() {
        if (listpadcastcontroller.padcastList.isEmpty) {
          return SizedBox(
            width: double.infinity,
            height: AppSizes.height(context) / 1.3,
            child: const Center(child: CircularProgressIndicator()),
          );
        }
        return RefreshIndicator(
          onRefresh: listpadcastcontroller.refreshListPodcastData,
          child: ListView.builder(
            itemCount: listpadcastcontroller.padcastList.length,
            itemBuilder: (context, index) {
              final itemPadcast = listpadcastcontroller.padcastList[index];
              // درست کردن برای هر پادکست اگه روش کلیک شد بره به صفحه اون پادسکت
              return InkWell(
                onTap: () {
                  Get.toNamed(AppRoutes.padcastpage, arguments: itemPadcast);
                },
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(0, 8, 0, 10),

                  child: Row(
                    // mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // عکس پادکست  مورد نظر
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          image: DecorationImage(
                            image: ImageHelper.getImage(
                              itemPadcast.imageUrlPadcast,
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      // یه فاصله کم که بین اون عکس متن کنارش  ایجاد بشه
                      SizedBox(width: 10),
                      // قرار گیری متن ها زیز هم  یعنی اسم پادکست و امس رون شخص مر بوط به پادکست
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // اسم پادکست مونظر
                          Text(
                            itemPadcast.namePadcast!,
                            style: TextStyle(
                              color: Colors.black,
                              fontFamily: "dana",
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          // یه فاطله کوچیک بین اسم پادکست و اسم شخص مونظر
                          SizedBox(height: 8),
                          // اسم ششخص  مربوط به اون پادکشت
                          Text(
                            itemPadcast.nameUserPadcast!,
                            style: TextStyle(
                              color: const Color.fromARGB(255, 90, 90, 90),
                              fontFamily: "dana",
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
