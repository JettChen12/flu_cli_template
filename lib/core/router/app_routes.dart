import 'package:flutter/material.dart';
import '../../pages/home_page.dart';

/// 应用路由配置
class AppRoutes {
  static const String home = '/';

  /// 路由映射表
  static Map<String, WidgetBuilder> get routes {
    return {
      home: (context) => const HomePage(),
    };
  }
}
