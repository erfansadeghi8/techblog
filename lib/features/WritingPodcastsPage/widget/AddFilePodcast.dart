import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:numberpicker/numberpicker.dart';
import 'package:techblog/core/constants/app_sizes.dart';
import 'package:techblog/core/constants/strings.dart';
import 'package:techblog/features/WritingPodcastsPage/WritingPodcastsPageController/WritingPodcastPageController.dart';

// ignore: must_be_immutable
class AddFilePodcast extends StatelessWidget {
  AddFilePodcast({super.key});
  var controller = Get.find<WritingPodcastsPageController>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 10, 20, 0),
      child: InkWell(
        onTap: () {
          showModalBottomSheet(
            isScrollControlled: true,
            context: context,
            builder: (context) {
              return Padding(
                padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 16,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 16,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 10, 30, 20),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: SvgPicture.string(
                                listSvg.svgLogoPageWriting,
                                width: 30,
                                height: 30,
                              ),
                            ),
                            SizedBox(width: 8),
                            Text(
                              "لطفا اسم فایل و  زمان فایل و خود فایل را انتخاب کنید ",
                              style: TextStyle(
                                color: Colors.black,
                                fontFamily: "dana",
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      SizedBox(
                        width: AppSizes.width(context) / 1.4,
                        height: 60,
                        child: Directionality(
                          textDirection: controller.textdirectionality.value,
                          child: TextFormField(
                            textAlign: controller.textalign.value,
                            maxLength: 40,
                            controller: controller.namePodcastepisode,
                            decoration: InputDecoration(
                              labelText: "متن  فایل ",
                              hintText:
                                  "موضوع قسمت مورد نظر فایل رو وارد کنید ",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.blue),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey),
                              ),
                            ),
                            onChanged: (value) {
                              controller.funTextNameEpisodePodcast(value);
                            },
                            style: TextStyle(
                              color: Colors.black,
                              fontFamily: "dana",
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 30),
                      Obx(() {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            InkWell(
                              onTap: () {
                                controller.addFilePodcasts();
                              },
                              child: Container(
                                width: 120,
                                height: 150,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    controller
                                                .selectedFilePodcast
                                                .value
                                                ?.path !=
                                            null
                                        ? Icon(
                                            Icons.file_download_done,
                                            size: 30,
                                          )
                                        : SvgPicture.string(
                                            listSvg.svgAddFilePodcast,
                                            width: 35,
                                            height: 35,
                                          ),
                                    SizedBox(height: 20),
                                    Text(
                                      controller
                                                  .selectedFilePodcast
                                                  .value
                                                  ?.path !=
                                              null
                                          ? "فایل انتخاب شد با این اسم"
                                          : "انتخاب فایل صوتی",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontFamily: "dana",
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      controller
                                                  .selectedFilePodcast
                                                  .value
                                                  ?.name !=
                                              null
                                          ? "${controller.selectedFilePodcast.value?.name}"
                                          : "",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontFamily: "dana",
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              width: 180,
                              height: 120,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Column(
                                    children: [
                                      NumberPicker(
                                        axis: Axis.vertical,
                                        value: controller.secend.value,
                                        minValue: 0,
                                        maxValue: 59,
                                        infiniteLoop: true,
                                        itemHeight: 30,
                                        itemWidth: 50,
                                        textStyle: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 14,
                                        ),
                                        selectedTextStyle: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),

                                        onChanged: (value) {
                                          controller.secend.value = value;
                                        },
                                      ),
                                      Text(
                                        "ثانیه",
                                        style: TextStyle(
                                          color: Color.fromARGB(255, 66, 4, 87),
                                          fontFamily: "dana",
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(bottom: 28),
                                    child: Text(
                                      ":",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  Column(
                                    children: [
                                      NumberPicker(
                                        axis: Axis.vertical,
                                        value: controller.minute.value,
                                        minValue: 0,
                                        maxValue: 59,
                                        infiniteLoop: true,
                                        itemHeight: 30,
                                        itemWidth: 50,
                                        textStyle: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 14,
                                        ),
                                        selectedTextStyle: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),

                                        onChanged: (value) {
                                          controller.minute.value = value;
                                        },
                                      ),
                                      Text(
                                        "دقیقه ",
                                        style: TextStyle(
                                          color: Color.fromARGB(255, 66, 4, 87),
                                          fontFamily: "dana",
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(bottom: 28),
                                    child: Text(
                                      ":",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  Column(
                                    children: [
                                      NumberPicker(
                                        axis: Axis.vertical,
                                        value: controller.house.value,
                                        minValue: 0,
                                        maxValue: 59,
                                        infiniteLoop: true,
                                        itemHeight: 30,
                                        itemWidth: 50,
                                        textStyle: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 14,
                                        ),
                                        selectedTextStyle: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),

                                        onChanged: (value) {
                                          controller.house.value = value;
                                        },
                                      ),
                                      Text(
                                        "ساعت",
                                        style: TextStyle(
                                          color: Color.fromARGB(255, 66, 4, 87),
                                          fontFamily: "dana",
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      }),
                      SizedBox(height: 20),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.lightGreen.shade800,
                          padding: EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(16),
                          ),
                          elevation: 5,
                        ),
                        onPressed: () {
                          if (controller.selectedFilePodcast.value == null ||
                              controller.namePodcastepisode.text
                                  .trim()
                                  .isEmpty) {
                            Get.snackbar(
                              "خطا",
                              "لطفا فایل و نام اپیزود را وارد کنید",
                              backgroundColor: Colors.red,
                              snackPosition: SnackPosition.TOP,
                            );
                            return;
                          } else {
                            controller.postListPodcastFIle();
                            Get.back();
                            Get.snackbar(
                              "ثبت ",
                              "فایل با موفقیت ثبت شد",
                              backgroundColor: Colors.lightGreen,
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          }
                        },
                        child: Text(
                          "تایید",
                          style: TextStyle(
                            color: Colors.black,
                            fontFamily: "dana",
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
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
              "اضافه کردن فایل ",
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
