import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/core/utils/image_helper.dart';
import 'package:techblog/features/ListPodcast/ListPodcastController/ListPadcastController.dart';

class ImgaeViewListPadcastPage extends StatelessWidget {
  ImgaeViewListPadcastPage({super.key});
  final ListpadcastController listpadcastcontroller = Get.find();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 320,
      child: Obx(() {
        if (listpadcastcontroller.padcastList.isEmpty) {
          return Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: listpadcastcontroller.padcastList.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            final postPadcat = listpadcastcontroller.padcastList[index];
            return InkWell(
              onTap: () {
                Get.toNamed(AppRoutes.padcastpage, arguments: postPadcat);
              },
              child: Container(
                height: 210,
                margin: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: Column(
                  children: [
                    Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        //عکس مربوط به پادکست  مور نطر
                        image: DecorationImage(
                          image: ImageHelper.getImage(
                            postPadcat.imageUrlPadcast,
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    // متن مربوط به پادکست ها
                    Text(
                      postPadcat.namePadcast!,
                      style: TextStyle(
                        fontFamily: "dana",
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
