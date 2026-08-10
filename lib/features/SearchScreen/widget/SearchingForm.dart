import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:techblog/features/SearchScreen/searchScreenController/searchScreenController.dart';

class SearchingForm extends StatelessWidget {
  SearchingForm({super.key});
  final Searchscreencontroller searchScreenController = Get.find();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 350,
      height: 60,
      child: Obx(
        () => Directionality(
          textDirection: searchScreenController.searchtextDirection.value,
          child: Form(
            key: searchScreenController.formSearchScreen,
            child: TextFormField(
              controller: searchScreenController.controlerSearchScreenText,
              keyboardType: TextInputType.webSearch,

              // این خط باعث می‌شود جهت متن با زبان کیبورد تغییر کند
              textAlign: searchScreenController.searchAlign.value,

              decoration: InputDecoration(
                hintText: "جست و جو ",
                hintStyle: TextStyle(
                  color: const Color.fromARGB(255, 153, 153, 153),
                  fontFamily: "dana",
                  fontSize: 12,
                  fontWeight: FontWeight.w100,
                ),
                prefixIcon: Icon(Icons.search),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.blue, width: 2),
                ),
              ),
              style: TextStyle(
                color: Colors.black,
                fontFamily: "dana",
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
              onChanged: searchScreenController.onSearchChanged,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "لطفا متنی وارد کنید برای جست و جو ";
                }
                return null;
              },
            ),
          ),
        ),
      ),
    );
  }
}
