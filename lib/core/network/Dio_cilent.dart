// ignore_for_file: file_names

import 'package:dio/dio.dart';
import 'package:techblog/core/network/url.dart';

class DioCilent {
  late final Dio _dio;

  DioCilent() {
    _dio = Dio(
      BaseOptions(
        // baseUrl: "http://192.168.1.101:4000/api",
        baseUrl: "${UrlTest().url}/api",
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {"content-Type": "application/json"},
      ),
    );
  }

  //متد برای گرفتن اطلاعات از سرور
  Future<Response> getServer(String url) async {
    try {
      final response = await _dio.get(url);
      return response;
    } catch (e) {
      // ignore: avoid_print
      print("Error fetching users: $e");

      return Response(
        requestOptions: RequestOptions(path: url),
        statusCode: 500,
        data: {"error": "Failed to fetch data"},
      );
    }
  }

  //متد ارسال متن به سرور

  Future<Response> postServer(
    String url,
    dynamic data, {
    Options? options,
  }) async {
    try {
      final respones = await _dio.post(url, data: data, options: options);
      return respones;
    } catch (e) {
      if (e is DioException) {
        print(e.type);
        print(e.message);
        print(e.response);
        print("TYPE: ${e.type}");
        print("MESSAGE: ${e.message}");
        print("ERROR: ${e.error}");
        print("STACK: ${e.stackTrace}");

        if (e.response != null) {
          return e.response!;
        }

        return Response(
          requestOptions: RequestOptions(path: url),
          statusCode: 500,
          data: {"message": e.message},
        );
      }

      return Response(
        requestOptions: RequestOptions(path: url),
        statusCode: 500,
        data: {"message": e.toString()},
      );
    }
  }
}
