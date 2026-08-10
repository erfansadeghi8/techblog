import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:techblog/core/constants/strings.dart';
import 'package:techblog/features/ArticlesDescriptionOne.dart';

class EditDescribetionsArticles extends StatelessWidget {
  const EditDescribetionsArticles({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 10, 20, 0),
      child: InkWell(
        onTap: () {
          Get.to(() => ArticlecontenteditorOne());
        },
        child: Row(
          children: [
            SvgPicture.string(
              listSvg.svgPen,
              width: 20,
              height: 20,
              // ignore: deprecated_member_use
              color: Color.fromARGB(255, 40, 107, 184),
            ),
            SizedBox(width: 10),
            Text(
              "ویرایش متن اصلی مقاله",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 40, 107, 184),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
