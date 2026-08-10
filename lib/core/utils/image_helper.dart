import 'dart:io';
import 'package:flutter/material.dart';
import 'package:techblog/core/network/url.dart';

class ImageHelper {
  // آدرس اصلی سرور (Base URL) خودت را اینجا قرار بده یا از فایل Config/UrlTest بخوان

  static ImageProvider<Object> getImage(String? path) {
    // ۱. بررسی خالی یا null بودن مسیر
    if (path == null || path.trim().isEmpty) {
      return const AssetImage("assets/images/placeholder.png");
    }

    String cleanPath = path.trim();

    // ۲. عکس از Assets پروژه
    if (cleanPath.startsWith("assets")) {
      return AssetImage(cleanPath);
    }

    // ۳. اگر آدرس نسبی از سرور است (مثلاً: uploads/images/pic.png یا /uploads/images/pic.png)
    // آن را تبدیل به آدرس کامل اینترنتی می‌کنیم
    if (!cleanPath.startsWith("http://") &&
        !cleanPath.startsWith("https://") &&
        !cleanPath.startsWith("/") &&
        !cleanPath.contains(":\\")) {
      if (cleanPath.startsWith("/")) {
        cleanPath = "${UrlTest().url}$cleanPath";
      } else {
        cleanPath = "${UrlTest().url}/$cleanPath";
      }
    }

    // ۴. عکس از سرور (Network) همراه با هدرهای لازم برای ngrok و localtunnel
    if (cleanPath.startsWith("http://") || cleanPath.startsWith("https://")) {
      return NetworkImage(
        cleanPath,
        headers: const {
          'ngrok-skip-browser-warning': 'true',
          'Bypass-Tunnel-Remainder': 'true',
          'Connection': 'keep-alive',
        },
      );
    }

    // ۵. عکس از حافظه محلی گوشی (مسیرهای مطلق سیستم‌عاملی)
    if (cleanPath.startsWith("/") || cleanPath.contains(":\\")) {
      try {
        final file = File(cleanPath);
        if (file.existsSync()) {
          return FileImage(file);
        }
      } catch (e) {
        debugPrint("خطا در خواندن فایل محلی: $e");
      }
    }

    // ۶. عکس پیش‌فرض در صورت عدم یافتن
    return const AssetImage("assets/images/placeholder.jpg");
  }
}
