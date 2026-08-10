// ignore_for_file: camel_case_types, must_be_immutable
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/core/constants/app_sizes.dart';
import 'package:techblog/features/ListPodcast/ListPodcastController/ListPadcastController.dart';
import 'package:techblog/features/ListPodcast/widget/AppbarListPadcasts.dart';
import 'package:techblog/features/ListPodcast/widget/ListPadcastsWidegt.dart';

class ListPadcast extends StatelessWidget {
  ListPadcast({super.key});
  final ListpadcastController listpadcastcontroller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(25, 40, 25, 0),
        child: Column(
          children: [
            AppbarListPadcasts(),
            Obx(() {
              if (listpadcastcontroller.padcastList.isEmpty) {
                return SizedBox(
                  width: double.infinity,
                  height: AppSizes.height(context) / 1.3,
                  child: const Center(child: CircularProgressIndicator()),
                );
              }
              return ListPadcastsWidegt();
            }),
          ],
        ),
      ),
    );
  }
}
