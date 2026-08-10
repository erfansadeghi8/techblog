import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:techblog/screens/signUp/signUpController/signUpController.dart';

// ignore: must_be_immutable
class FiledPhoneAndCode extends StatelessWidget {
  FiledPhoneAndCode({super.key});

  var signUpController = Get.find<Signupcontroller>();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Obx(() {
          return Text(
            signUpController.stepForm.value == 1
                ? "لطفا شماره ی خود را وارد کنید "
                : "لطفا کد را وارد کنید ",
            style: TextStyle(
              color: Colors.black,
              fontFamily: "dana",
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          );
        }),
        SizedBox(height: 20),
        SizedBox(
          width: 350,
          height: 60,
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Obx(() {
              return Form(
                key: signUpController.stepForm.value == 1
                    ? signUpController.formKeyPhoneNumber
                    : signUpController.formKeyCode,
                child: TextFormField(
                  controller: signUpController.stepForm.value == 1
                      ? signUpController.controllerTextPhoneNumber
                      : signUpController.controllernumberCode,
                  keyboardType: signUpController.stepForm.value == 1
                      ? TextInputType.phone
                      : TextInputType.number,
                  focusNode: signUpController.codeFocus,
                  textInputAction: TextInputAction.done,
                  style: TextStyle(
                    color: Colors.black,
                    fontFamily: "dana",
                    fontSize: 16,
                  ),
                  decoration: InputDecoration(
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
                    prefixText: signUpController.stepForm.value == 1
                        ? "+98  "
                        : "",
                    prefixStyle: const TextStyle(
                      color: Colors.green,
                      fontSize: 16,
                      fontFamily: "dana",
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return signUpController.stepForm.value == 1
                          ? "لطفا شماره ی را وارد کنید "
                          : "کد وارد شده صحیح نیست ";
                    }
                    if (signUpController.stepForm.value == 1) {
                      if (signUpController.stepForm.value == 1) {
                        if (value.length < 11 || value.length > 11) {
                          return "شماره موبایل  نامعتبر است ";
                        }
                      }
                    } else {
                      if (value.length < 4 || value.length > 4) {
                        return "کد باید 5 رقمی باشد";
                      }
                    }
                    if (signUpController.phoneNumberError.value.isNotEmpty) {
                      return signUpController.phoneNumberError.value;
                    }
                    return null;
                  },
                  onChanged: (value) =>
                      signUpController.phoneNumberError.value = "",
                ),
              );
            }),
          ),
        ),
        Obx(() {
          if (signUpController.stepForm.value == 2) {
            // محاسبه درصد باقی‌مونده از تایمر
            // ignore: unused_local_variable
            int remaining =
                signUpController.timerControoler.secondsRemaining.value;
            // ignore: unused_local_variable
            int initial = signUpController.timerControoler.initialSeconds.value;
            if (remaining > 0) {
              double progress = remaining / initial;
              return Center(
                child: Transform.scale(
                  scale: 2.0,
                  child: SizedBox(
                    width: 120,
                    height: 120,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // حلقه پس‌زمینه (خاکستری)
                        CircularProgressIndicator(
                          value: 1.0,
                          backgroundColor: Colors.grey.shade300,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.transparent,
                          ),
                          strokeWidth: 6,
                        ),
                        // حلقه اصلی (با پیشرفت تایمر)
                        CircularProgressIndicator(
                          value: progress, // مقدار بین 0 تا 1
                          backgroundColor: Colors.transparent,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.green,
                          ),
                          strokeWidth: 5,
                        ),
                        // متن تایمر در مرکز
                        Text(
                          signUpController.timerControoler.formatTime(
                            signUpController
                                .timerControoler
                                .secondsRemaining
                                .value,
                          ),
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
              );
            } else {
              return InkWell(
                onTap: () {
                  signUpController.sendCOdeNew();
                  signUpController.timerControoler.resetTimer();
                  signUpController.timerControoler.startTimer();

                  // فراخوانی متد ارسال کد
                  signUpController.sendCOdeNew();
                },
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    'ارسال کد مجدد',
                    style: TextStyle(
                      color: const Color.fromARGB(255, 2, 155, 15),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }
          } else {
            return SizedBox.shrink();
          }
        }),
        SizedBox(
          width: 120,
          height: 50,
          child: ElevatedButton(
            onPressed: () async {
              FocusScope.of(context).unfocus();
              if (signUpController.stepForm.value == 1) {
                if (signUpController.formKeyPhoneNumber.currentState!
                    .validate()) {
                  // ignore: unused_local_variable
                  bool success = await signUpController.submitPhonenumer();
                  if (success) {
                    signUpController.stepForm.value = 2;

                    Future.microtask(() {
                      signUpController.controllerTextPhoneNumber.clear();
                      signUpController.controllernumberCode.clear();
                    });
                  }
                }
              } else if (signUpController.stepForm.value == 2) {
                if (signUpController.formKeyCode.currentState!.validate()) {
                  signUpController.verifyCode();
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color.fromARGB(255, 66, 4, 87),
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
            ),
            child: Center(
              child: Text(
                'ادامه ',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: "dana",
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
