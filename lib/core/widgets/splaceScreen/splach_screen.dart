import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/gen/assets.gen.dart';
import 'package:techblog/core/widgets/splaceScreen/splaceScreenController/splaceScreenController.dart';

class SplachScreen extends StatelessWidget {
  const SplachScreen({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(SplashController());
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Assets.images.logo.image(
                width: 200,
                height: 120,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 4),
              // SpinKitRing(
              //   color: const Color.fromARGB(255, 71, 179, 0),
              //   size: 50.0,
              // ),
              CircularProgressIndicator(),
            ],
          ),
        ),
      ),
    );
  }
}
