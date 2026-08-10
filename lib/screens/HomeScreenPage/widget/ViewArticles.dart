import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:techblog/core/constants/colors.dart' as colorsitem;
import 'package:techblog/core/constants/strings.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/screens/HomeScreenPage/HomeScreen_controller/HomeScreenController.dart';

class ViewArticles extends StatelessWidget {
  ViewArticles({super.key});
  final Homescreencontroller homescreencontroller = Get.find();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 0, 20, 0),
        child: Row(
          children: [
            Icon(
              CupertinoIcons.pencil_outline,
              color: colorsitem.ColorsItem.titleTextColor,
              size: 35,
            ),
            SizedBox(width: 16),
            InkWell(
              //رورد به قسمت مقاله ها
              onTap: () {
                Get.toNamed(AppRoutes.listarticles);
              },
              //متن اولی که مربوط به مقاله هاست
              child: Text(
                TextString.titleOneHome,
                style: TextStyle(
                  color: colorsitem.ColorsItem.titleTextColor,
                  fontFamily: "dana",
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
