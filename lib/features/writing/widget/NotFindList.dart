import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:techblog/core/constants/strings.dart';
import 'package:techblog/features/writing/writingController/WritingController.dart';

class NotFindList extends StatelessWidget {
  NotFindList({super.key});
  final WritingController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 0, 0, 80),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.string(
                listSvg.svgLogoPageWriting,
                width: 150,
                height: 150,
              ),
              SizedBox(height: 20),
              SizedBox(
                width: 270,
                child: Align(
                  alignment: AlignmentGeometry.center,
                  child: Text(
                    textAlign: TextAlign.center,
                    "هنوز ${controller.data["title"]} ای به جامعه گیک های فارسی اضافه نکردی !!!",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 119, 116, 116),
                      fontFamily: "dana",
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
