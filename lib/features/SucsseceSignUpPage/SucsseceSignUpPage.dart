// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:techblog/core/constants/strings.dart';
import 'package:techblog/features/SucsseceSignUpPage/widget/FormSuccessSignUp.dart';
import 'package:techblog/features/sucsseceSignUpPage/SucsseceSignUpPageController/sucsseceSignUpPageController.dart';
import 'package:techblog/screens/mainScreen/mainScreenController/main_controller.dart';

class SucsseceSignUpPage extends StatelessWidget {
  final String token;
  SucsseceSignUpPage({super.key, required this.token, required String message});
  final SucsseceSignUpPageController signIngPageController = Get.find();

  @override
  Widget build(BuildContext context) {
    Get.find<MainController>();
    // Get.find<AuthController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(0, 50, 0, 0),
        child: SingleChildScrollView(
          child: SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.string(
                  listSvg.svgstringLego,
                  width: 120,
                  height: 120,
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: 220,
                  height: 60,
                  child: Text(
                    "تبریک میگم ، شماره با موفقیت تایید شد لطفا اطلاعات ثبت نام رو کامل کن",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: "dana",
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                FormSuccessSignUp(),
                SizedBox(height: 40),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 66, 4, 87),
                    padding: EdgeInsets.symmetric(horizontal: 52, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                  onPressed: signIngPageController.isLoding.value
                      ? null
                      : () async {
                          if (signIngPageController.formSignUp.currentState!
                              .validate()) {
                            signIngPageController.listDataFild();
                            signIngPageController.controllerTextName.clear();
                            signIngPageController.controllerTextFamily.clear();
                            signIngPageController.controllerTextEmail.clear();
                            signIngPageController.controllerTextPassword
                                .clear();
                            signIngPageController.formSignUp.currentState!
                                .reset();
                            signIngPageController.showError = false;
                            await signIngPageController.postSignupForm(token);
                          } else {
                            print("فیلد ها کامل پرنشده ");
                            signIngPageController.showError = true;
                          }
                        },
                  child: signIngPageController.isLoding.value
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          "ادامه ",
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: "dana",
                            fontSize: 16,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget buildCheckItem(bool isValid, String text) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(0, 5, 30, 5),
    child: Row(
      children: [
        Icon(
          isValid ? Icons.check_circle : Icons.cancel,
          color: isValid ? Colors.green : Colors.red,
          size: 14,
        ),
        SizedBox(width: 8),
        Text(
          textAlign: TextAlign.center,
          text,
          style: TextStyle(
            color: isValid ? Colors.green : Colors.red,
            fontSize: 14,
          ),
        ),
      ],
    ),
  );
}
