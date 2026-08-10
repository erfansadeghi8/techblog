import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class AppbarListPadcasts extends StatelessWidget {
  const AppbarListPadcasts({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: Color.fromARGB(255, 151, 120, 175),
          ),
          child: IconButton(
            onPressed: () => Get.back(),
            icon: Icon(
              CupertinoIcons.arrow_right,
              color: Colors.white,
              size: 25,
            ),
          ),
        ),
        Text(
          "لیست پادکست ها ",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontFamily: "dana",
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
