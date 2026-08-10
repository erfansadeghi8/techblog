import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:techblog/core/constants/strings.dart';
import 'package:techblog/core/router/app_routes.dart';

class ShoModalButtonpodcast extends StatelessWidget {
  const ShoModalButtonpodcast({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
        elevation: 0,
      ),
      onPressed: () {
        Get.back();
        Get.toNamed(
          AppRoutes.writing,
          arguments: {"id": 1, "type": "Padcasts", "title": " پادکست"},
        );
      },
      child: Row(
        children: [
          SvgPicture.string(listSvg.svgPadcasts, width: 30, height: 30),
          SizedBox(width: 16),
          Text(
            "مدیریت پادکست ها",
            style: TextStyle(
              fontFamily: "dana",
              fontSize: 13,
              fontWeight: FontWeight.w100,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
