import 'package:flutter/material.dart';
import 'app.dart';
import 'core/network/http_util.dart';

void main() {
  // 初始化 HttpUtil
  HttpUtil().configure(
    baseUrl: 'https://jsonplaceholder.typicode.com',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  );

  runApp(const App());
}
