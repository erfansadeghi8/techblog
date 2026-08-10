import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:techblog/features/writing/writingController/WritingController.dart';

class HeaderWritingPage extends StatelessWidget {
  HeaderWritingPage({super.key});

  final WritingController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Padding(
        padding: EdgeInsetsGeometry.fromLTRB(20, 40, 20, 0),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 151, 120, 175),
                    borderRadius: BorderRadius.circular(1000),
                  ),
                  child: Icon(Icons.arrow_back, size: 30, color: Colors.white),
                ),
              ),
              Text(
                "مدیریت ${controller.data['title']} ها",
                style: TextStyle(
                  color: const Color.fromARGB(255, 66, 4, 87),
                  fontFamily: "dana",
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
