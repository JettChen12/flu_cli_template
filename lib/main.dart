import 'package:flutter/material.dart';
import 'app.dart';
import 'utils/http/http_util.dart';

void main() {
  // 初始化 HttpUtil（可选，使用默认配置）
  // 如需自定义配置，参考 utils/http/http_config_example.dart
  HttpUtil.init(
    baseUrl: 'https://jsonplaceholder.typicode.com',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  );

  runApp(const App());
}
