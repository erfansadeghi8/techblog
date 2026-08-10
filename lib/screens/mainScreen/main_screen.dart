import 'package:flutter/material.dart';
import 'package:techblog/screens/mainScreen/widget/AppBar.dart';
import 'package:techblog/screens/mainScreen/widget/AppDrawer.dart';
import 'package:techblog/screens/mainScreen/widget/navbarHome.dart';

// ignore: must_be_immutable
class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(child: AppDrawer()),
      appBar: AppBarCutom(),
      body: Navbarhome(),
    );
  }
}
