import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:techblog/core/constants/colors.dart' as colorsitem;
import 'package:techblog/core/constants/strings.dart';
import 'package:techblog/core/router/app_routes.dart';

class ViewPadcasts extends StatelessWidget {
  const ViewPadcasts({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(0, 10, 0, 0),
      child: InkWell(
        onTap: () {
          Get.toNamed(AppRoutes.listpadcast);
        },
        child: SizedBox(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 20, 0),
            child: Row(
              children: [
                Icon(
                  CupertinoIcons.mic_fill,
                  color: colorsitem.ColorsItem.titleTextColor,
                  size: 35,
                ),
                SizedBox(width: 14),
                //متن دومی که مربوط به پادکست ها است
                Text(
                  TextString.titleTwoHome,
                  style: TextStyle(
                    color: colorsitem.ColorsItem.titleTextColor,
                    fontFamily: "dana",
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
