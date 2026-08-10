import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:techblog/app.dart';

void main(List<String> args) async {
  await GetStorage.init();
  runApp(MyApp());
}
