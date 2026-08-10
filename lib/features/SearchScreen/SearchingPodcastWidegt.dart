// ignore_for_file: strict_top_level_inference
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/model/model.dart';

class SearchingPodcastWidegt extends StatelessWidget {
  // ignore: prefer_typing_uninitialized_variables
  final padcast;
  const SearchingPodcastWidegt({super.key, required this.padcast});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      itemCount: padcast.length,
      itemBuilder: (context, index) {
        final itemPadcast = padcast[index];
        return InkWell(
          onTap: () {
            final post = padcastListModel.formJson(itemPadcast);
            Get.toNamed(AppRoutes.padcastpage, arguments: post);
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
                      image: AssetImage(itemPadcast['imageUrlPadcast']),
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
                      itemPadcast['namePadcast'],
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
                      itemPadcast['nameUserPadcast'],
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
    );
  }
}
