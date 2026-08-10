import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:techblog/core/widgets/CustomTextField.dart';
import 'package:techblog/features/sucsseceSignUpPage/SucsseceSignUpPage.dart';
import 'package:techblog/features/sucsseceSignUpPage/SucsseceSignUpPageController/sucsseceSignUpPageController.dart';

class FormSuccessSignUp extends StatelessWidget {
  FormSuccessSignUp({super.key});
  final SucsseceSignUpPageController signIngPageController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Form(
        key: signIngPageController.formSignUp,
        child: Column(
          children: [
            Customtextfield(
              textInputAction: TextInputAction.next,
              focusNode: signIngPageController.nameFocus,
              nextFocus: signIngPageController.familyFocus,
              textAlign: signIngPageController.fiedlTextAlignName.value,
              hintText: "نام خود را وارد کنید ",
              controller: signIngPageController.controllerTextName,
              keyboardType: TextInputType.name,

              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "لطفا نام خودرا وارد کنید ";
                }
                if (value.length < 3) {
                  return "نام باید بیشتر3 حروف باشد";
                }
                return null;
              },
              onChangedFun: (value) =>
                  signIngPageController.onValueChangedName(value),
              fontsize: 16,
              width: 350,
              height: 50,
              textDirection: signIngPageController.fiedlTextDirectionName.value,
              prefixIcon: (CupertinoIcons.profile_circled),
            ),
            SizedBox(height: 10),
            Customtextfield(
              textInputAction: TextInputAction.next,
              focusNode: signIngPageController.familyFocus,
              textAlign: signIngPageController.fiedlTextAlignFamily.value,
              hintText: "فامیلی خود را وارد کنید ",
              controller: signIngPageController.controllerTextFamily,
              keyboardType: TextInputType.name,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "لطفا فامیلی خودرا وارد کنید ";
                }
                if (value.length < 3) {
                  return "فامیلی باید بیشتر3 حروف باشد";
                }
                return null;
              },
              nextFocus: signIngPageController.emailFocus,

              onChangedFun: (value) =>
                  signIngPageController.onValueChangedFamitly(value),
              fontsize: 16,
              width: 350,
              height: 50,
              textDirection:
                  signIngPageController.fiedlTextDirectionFamily.value,
              prefixIcon: (CupertinoIcons.profile_circled),
            ),
            SizedBox(height: 10),
            Customtextfield(
              textInputAction: TextInputAction.next,
              focusNode: signIngPageController.emailFocus,
              textAlign: signIngPageController.fiedlTextAlignEmail.value,
              hintText: "ایمیل م خود را وارد کنید ",
              controller: signIngPageController.controllerTextEmail,
              keyboardType: TextInputType.emailAddress,
              validator: (value) => signIngPageController.validateEmail(value),
              onChangedFun: (value) =>
                  signIngPageController.onValueChangedEmail(value),
              nextFocus: signIngPageController.passwordFocus,

              fontsize: 16,
              width: 350,
              height: 50,
              textDirection:
                  signIngPageController.fiedlTextDirectionEmail.value,
              prefixIcon: (Icons.email),
            ),
            SizedBox(height: 10),
            Customtextfield(
              suffixIcon: signIngPageController.isLookPassword.value
                  ? CupertinoIcons.eye_fill
                  : Icons.no_encryption_outlined,
              onSuffixTap: () => signIngPageController.isLookPassword.value =
                  !signIngPageController.isLookPassword.value,
              textInputAction: TextInputAction.done,
              focusNode: signIngPageController.passwordFocus,
              textAlign: signIngPageController.fiedlTextAlignPassword.value,
              hintText: "لطفا پسورد خورد رو وارد کنید ",
              controller: signIngPageController.controllerTextPassword,
              obscureText: signIngPageController.isLookPassword.value,
              keyboardType: TextInputType.visiblePassword,
              onChangedFun: (value) {
                if (value.isNotEmpty) {
                  signIngPageController.validatepassword(value);
                  signIngPageController.onValueChangedPassword(value);
                } else {
                  signIngPageController.hascappercas.value = false;
                  signIngPageController.hasNumber.value = false;
                  signIngPageController.hasSymbol.value = false;
                }
              },
              validator: (value) {
                return signIngPageController.validatorFinal(value);
              },
              fontsize: 16,
              width: 350,
              height: 50,
              textDirection:
                  signIngPageController.fiedlTextDirectionPassword.value,
              prefixIcon: (Icons.password_sharp),
            ),

            signIngPageController.showError == false
                ? Column(
                    children: [
                      buildCheckItem(
                        signIngPageController.hascappercas.value,
                        "حروف بزرگ (A-Z)",
                      ),
                      buildCheckItem(
                        signIngPageController.hasNumber.value,
                        "اعداد (0-9)",
                      ),
                      buildCheckItem(
                        signIngPageController.hasSymbol.value,
                        "علامت‌ها (._*%-)",
                      ),
                    ],
                  )
                : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
