import 'package:flutter/material.dart';
import '../../pages/index.dart';

/// 应用路由配置
///
/// 使用方式：
/// Navigator.pushNamed(context, AppRoutes.home);
/// 或 NavigatorUtil.pushNamed(AppRoutes.home);
class AppRoutes {
  AppRoutes._();

  // 路由常量
  static const String home = '/';
  static const String userList = '/user-list';
  // 网络示例路由 - 由 CLI 动态注入

  /// Material 路由映射
  /// 在 app.dart 中使用: MaterialApp(routes: AppRoutes.routes, ...)
  static Map<String, WidgetBuilder> get routes {
    return {
      home: (context) => const HomePage(),
      userList: (context) => const UserListPage(),
      // 网络示例路由映射 - 由 CLI 动态注入
    };
  }
}
