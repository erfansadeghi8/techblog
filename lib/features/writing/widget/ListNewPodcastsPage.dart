import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/core/utils/image_helper.dart';
import 'package:techblog/features/ListPodcast/ListPodcastController/ListPadcastController.dart';
import 'package:techblog/features/writing/writingController/WritingController.dart';

class ListNewPodcastsPage extends StatelessWidget {
  ListNewPodcastsPage({super.key});
  final ListpadcastController listpadcastcontroller = Get.find();
  final WritingController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return RefreshIndicator(
        onRefresh: controller.refreshWritingPodcastsNewPage,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 30, 0),
          child: ListView.builder(
            itemCount: controller.dataPadcasts.length,
            itemBuilder: (context, index) {
              // ignore: unused_local_variable
              final itemPadcast = controller.dataPadcasts[index];
              return InkWell(
                onTap: () {
                  Get.toNamed(AppRoutes.padcastpage, arguments: itemPadcast);
                },
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(0, 8, 0, 10),
                  child: Row(
                    children: [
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
                      SizedBox(width: 10),
                      Column(
                        children: [
                          Text(
                            itemPadcast.namePadcast!,
                            style: TextStyle(
                              color: Colors.black,
                              fontFamily: "dana",
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            itemPadcast.nameUserPadcast!,
                            style: TextStyle(
                              color: Colors.black,
                              fontFamily: "dana",
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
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
        ),
      );
    });
  }
}
