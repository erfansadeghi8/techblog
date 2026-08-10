import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:techblog/core/constants/strings.dart';
import 'package:techblog/screens/signUp/signUpController/signUpController.dart';
import 'package:techblog/screens/signUp/widget/FiledPhoneAndCode.dart';

// ignore: must_be_immutable
class SignUp extends StatelessWidget {
  SignUp({super.key});

  var signUpController = Get.find<Signupcontroller>();

  // final TimerController timerControoler = Get.put(TimerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.string(listSvg.svgstringLego, width: 120, height: 120),
            SizedBox(height: 20),
            Text(
              "به تک‌بلاگ خوش اومدی",
              style: TextStyle(
                color: const Color.fromARGB(255, 160, 160, 160),
                fontFamily: "dana",
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              width: 280,
              child: Text(
                textAlign: TextAlign.center,
                "برای ارسال مطلب و پادکست باید حتما  ثبت نام کنی ",
                style: TextStyle(
                  color: const Color.fromARGB(255, 160, 160, 160),
                  fontFamily: "dana",
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () async {
                await showModalBottomSheet(
                  isScrollControlled: true,
                  context: context,
                  builder: (context) {
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20),
                          ),
                        ),
                        width: double.infinity,
                        height: 400,
                        child: FiledPhoneAndCode()
                      ),
                    );
                  },
                );
                signUpController.stepForm.value = 1;
                signUpController.controllerTextPhoneNumber.clear();
                signUpController.controllernumberCode.clear();
                signUpController.formKeyPhoneNumber.currentState?.reset();
                signUpController.formKeyCode.currentState?.reset();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 66, 4, 87),
                padding: EdgeInsets.symmetric(horizontal: 42, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: Text(
                "ثبت نام ",
                style: TextStyle(
                  fontFamily: "dana",
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
