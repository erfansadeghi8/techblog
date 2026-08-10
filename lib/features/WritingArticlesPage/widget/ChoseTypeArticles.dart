import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:techblog/features/WritingArticlesPage/WritingArticlesPageController/WritingArticlesPageController.dart';

class ChoseTypeArticles extends StatelessWidget {
  ChoseTypeArticles({super.key});
  final WritingArticlesPageController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Form(
        key: controller.formkeytypeArticles,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10, // کاهش از 10 به 6
              ),
              child: DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: "تایپ مقاله را انتخاب کنید ",
                  labelStyle: TextStyle(
                    fontSize: 12, // کوچیک‌تر
                    fontWeight: FontWeight.w500,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey[400]!, width: 1),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey[400]!, width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.green, width: 1.5),
                  ),
                  prefixIcon: Icon(
                    Icons.article_outlined,
                    size: 18, // کوچیک‌تر
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8, // کاهش ارتفاع
                  ),
                  isDense: true, // ✅ مهم
                ),
                initialValue: controller.selectedTypeArticles.value,
                items:
                    ["بازی رایانه ای", "رمز ارز ها", "برنامه نویسی", "پادکست "]
                        .map(
                          (option) => DropdownMenuItem(
                            value: option,
                            child: Text(
                              option,
                              style: TextStyle(
                                fontSize: 13, // کوچیک‌تر
                              ),
                            ),
                          ),
                        )
                        .toList(),
                onChanged: (value) {
                  controller.selectedTypeArticles.value = value!;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "لطفا یک تایپ برای مقاله انتخاب کنید ";
                  }
                  return null;
                },
                dropdownColor: Colors.white,
                icon: Icon(
                  Icons.arrow_drop_down,
                  size: 24, // کاهش از 30
                ),
                iconSize: 24,
                isExpanded: true,
                style: TextStyle(
                  fontSize: 13, // کاهش از 15
                  color: Colors.black87,
                ),
                // محدود کردن ارتفاع کلی
                menuMaxHeight: 200, // ارتفاع منوی بازشو
              ),
            ),
          ],
        ),
      ),
    );
  }
}
