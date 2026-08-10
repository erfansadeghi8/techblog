import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/gen/assets.gen.dart';

class AppBarCutom extends StatelessWidget implements PreferredSizeWidget {
  const AppBarCutom({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.amber,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: Builder(
        builder: (context) => IconButton(
          icon: const Icon(CupertinoIcons.line_horizontal_3, size: 30),
          onPressed: () {
            Scaffold.of(context).openDrawer();
          },
        ),
      ),
      title: Assets.images.logo.image(width: 100),
      centerTitle: true,
      actions: [
        IconButton(
          onPressed: () {
            Get.toNamed(AppRoutes.search);
          },
          icon: const Icon(CupertinoIcons.search, size: 26),
        ),
      ],
    );
  }
}
