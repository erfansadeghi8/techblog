import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:techblog/core/widgets/CustomTextField.dart';
import 'package:techblog/core/constants/strings.dart';
import 'package:techblog/screens/LoginScreen/LoginScreencontroller/LoginScreencontroller.dart';

class Loginscreen extends StatelessWidget {
  Loginscreen({super.key});

  final Loginscreencontroller loginscreencontroller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // SizedBox(height: 30),
                  SvgPicture.string(
                    listSvg.svgstringLego,
                    width: 120,
                    height: 120,
                  ),
                  Obx(() {
                    return Form(
                      key: loginscreencontroller.formLogin,
                      child: Column(
                        children: [
                          SizedBox(height: 50),
                          Customtextfield(
                            textInputAction: TextInputAction.next,
                            focusNode: loginscreencontroller.emailFocus,
                            hintText: "email",
                            textAlign: TextAlign.left,
                            controller: loginscreencontroller.cotrollerEmail,
                            keyboardType: TextInputType.emailAddress,
                            textDirection: TextDirection.ltr,
                            width: 300,
                            height: 30,
                            fontsize: 16,
                            validator: (value) =>
                                loginscreencontroller.validateEmail(value),
                            nextFocus: loginscreencontroller.passwordFocus,

                            prefixIcon: (CupertinoIcons.profile_circled),
                          ),
                          SizedBox(height: 20),
                          Customtextfield(
                            suffixIcon:
                                loginscreencontroller.isLookPassword.value
                                ? Icons.password_outlined
                                : Icons.password,
                            onSuffixTap: () =>
                                loginscreencontroller.isLookPassword.value =
                                    !loginscreencontroller.isLookPassword.value,
                            textInputAction: TextInputAction.done,
                            focusNode: loginscreencontroller.passwordFocus,
                            hintText: "password",
                            textAlign: TextAlign.left,
                            controller:
                                loginscreencontroller.controllerPassword,
                            keyboardType: TextInputType.visiblePassword,
                            textDirection: TextDirection.ltr,
                            obscureText:
                                loginscreencontroller.isLookPassword.value,
                            width: 300,
                            height: 30,
                            fontsize: 16,
                            onChangedFun: (value) {
                              if (value.isNotEmpty) {
                                loginscreencontroller.validatepassword(value);
                              } else {
                                loginscreencontroller.hascappercas.value =
                                    false;
                                loginscreencontroller.hasNumber.value = false;
                                loginscreencontroller.hasSymbol.value = false;
                              }
                            },
                            validator: (value) {
                              return loginscreencontroller.validatorFinal(
                                value,
                              );
                            },
                            prefixIcon: (CupertinoIcons.padlock_solid),
                          ),
                        ],
                      ),
                    );
                  }),
                  SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 66, 4, 87),
                      padding: EdgeInsets.symmetric(
                        horizontal: 52,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    onPressed: loginscreencontroller.isLogin.value
                        ? null
                        : () async {
                            if (loginscreencontroller.formLogin.currentState!
                                .validate()) {
                              loginscreencontroller.funListFormLoginAdd();
                              await loginscreencontroller
                                  .postFormListLoginFun();
                              loginscreencontroller.cotrollerEmail.clear();
                              loginscreencontroller.controllerPassword.clear();
                              loginscreencontroller.formLogin.currentState!
                                  .reset();
                            }
                          },

                    child: Text(
                      "login",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "danan",
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
