import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:techblog/core/constants/strings.dart';
import 'package:techblog/features/WritingArticlesPage/WritingArticlesPageController/WritingArticlesPageController.dart';
import 'package:techblog/model/model.dart';

class ChoseCategoryArticles extends StatelessWidget {
  ChoseCategoryArticles({super.key});
  final WritingArticlesPageController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 10, 20, 0),
      child: InkWell(
        onTap: () async {
          await showModalBottomSheet(
            context: context,
            builder: (context) {
              return Padding(
                padding: EdgeInsets.fromLTRB(10, 25, 10, 25),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 30),
                      //متن انتخاب عنوان مقاله
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 10, 10, 20),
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
                            SizedBox(width: 10),
                            Text(
                              "روی دسته بندی مرتط ضربه بزن تا به مقاله اضافه بشه ",
                              style: TextStyle(
                                color: Colors.black,
                                fontFamily: "dana",
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            // SizedBox(height: 20),
                          ],
                        ),
                      ),
                      // SizedBox(height: 20),
                      //لیست انتخاب هایی که وجد دارن برای عنونا مقاله
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                        child: GridView.count(
                          crossAxisCount: 3,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          shrinkWrap: true,
                          childAspectRatio: 3.2,
                          physics: NeverScrollableScrollPhysics(),
                          children: List.generate(controller.listcategort.length, (
                            index,
                          ) {
                            final list = controller.listcategort[index];
                            return InkWell(
                              onTap: () {
                                var result = controller.listcategortSelect.any(
                                  (a) =>
                                      a.namelistCategorysucses ==
                                      list.namelistCategorysucses,
                                );
                                if (!result) {
                                  controller.listcategortSelect.add(
                                    ListCategorysucsesModal(
                                      id: list.id,
                                      namelistCategorysucses:
                                          list.namelistCategorysucses,
                                    ),
                                  );
                                  if (Get.isSnackbarOpen) {
                                    Get.back();
                                  }
                                  // Get.snackbar(
                                  //   "موفق",
                                  //   "این عنوان ${list.namelistCategorysucses} انتخاب شد ",
                                  //   backgroundColor: const Color.fromARGB(
                                  //     255,
                                  //     4,
                                  //     189,
                                  //     28,
                                  //   ),
                                  // );
                                } else {
                                  if (Get.isSnackbarOpen) {
                                    Get.back();
                                  }
                                  Get.snackbar(
                                    "خطا",
                                    "این عنوان ${list.namelistCategorysucses} انتخاب شده است ",
                                    backgroundColor:
                                        Colors.amberAccent.shade700,
                                  );
                                }
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  gradient: LinearGradient(
                                    colors: [
                                      Color.fromARGB(255, 2, 252, 148),
                                      Color.fromARGB(255, 0, 114, 66),
                                    ],
                                  ),
                                ),
                                child: Center(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.string(
                                        listSvg.svgHashtak,
                                        width: 10,
                                        height: 10,
                                        // ignore: deprecated_member_use
                                        color: Colors.black,
                                      ),
                                      SizedBox(width: 10),
                                      Text(
                                        list.namelistCategorysucses,
                                        style: TextStyle(
                                          color: const Color.fromARGB(
                                            255,
                                            0,
                                            0,
                                            0,
                                          ),
                                          fontFamily: "dana",
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                      SizedBox(height: 20),
                      //ایکون فلش رو به پایین
                      SvgPicture.string(
                        listSvg.svgFlashdown,
                        width: 70,
                        height: 70,
                      ),
                      SizedBox(height: 20),
                      // لیست انتخاب شده ای عنونا مقاله
                      Obx(() {
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                          child: GridView.count(
                            crossAxisCount: 3,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            shrinkWrap: true,
                            childAspectRatio: 3.2,
                            physics: NeverScrollableScrollPhysics(),
                            children: List.generate(
                              controller.listcategortSelect.length,
                              (index) {
                                final list =
                                    controller.listcategortSelect[index];
                                return InkWell(
                                  onTap: () {
                                    controller.listcategortSelect.removeWhere(
                                      (item) =>
                                          item.namelistCategorysucses ==
                                          list.namelistCategorysucses,
                                    );

                                    if (Get.isSnackbarOpen) {
                                      Get.back();
                                    }
                                    Get.snackbar(
                                      "موفق",
                                      "این عنوان ${list.namelistCategorysucses} با موفقیت حذف شد ",
                                      backgroundColor: const Color.fromARGB(
                                        255,
                                        8,
                                        223,
                                        133,
                                      ),
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      gradient: LinearGradient(
                                        colors: [
                                          Color.fromARGB(255, 0, 163, 150),
                                          Color.fromARGB(255, 61, 189, 157),
                                        ],
                                      ),
                                    ),
                                    child: Center(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.string(
                                            listSvg.svgHashtak,
                                            width: 10,
                                            height: 10,
                                          ),
                                          SizedBox(width: 10),
                                          Text(
                                            list.namelistCategorysucses,
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontFamily: "dana",
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      }),
                      SizedBox(height: 20),
                      //دکمه تایید برای ثبت موارد انتخاب شده
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 64, 4, 87),
                          padding: EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 10,
                          ),
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          if (Get.isSnackbarOpen) {
                            Get.back();
                          }
                          Get.back();

                          Get.snackbar(
                            "تایید",
                            "عنوان مقاله با موفیقت ثبت شد ",
                            backgroundColor: Colors.green.shade400,
                          );
                          null;

                          // if (null) {
                          //   Get.back();
                          // }
                        },
                        child: Text(
                          "تایید",
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: "dana",
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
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
              "انتخاب عنوان مقاله ",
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
