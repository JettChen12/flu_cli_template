import 'package:flutter/material.dart';
import '../../pages/index.dart';

/// 应用路由配置
///
/// 使用方式：
/// Navigator.pushNamed(context, AppRoutes.home);
/// 或 RouterUtil.pushNamed(context, AppRoutes.home);
class AppRoutes {
  AppRoutes._();

  // 路由常量
  static const String home = '/';
  static const String splash = '/splash';
  static const String photoList = '/photo-list';
  static const String photoDetail = '/photo-detail';
  static const String settings = '/settings';
  static const String liteUserList = '/liteUserList';
  static const String login = '/login';

  /// Material 路由映射
  /// 在 app.dart 中使用: MaterialApp(routes: AppRoutes.routes, ...)
  static Map<String, WidgetBuilder> get routes {
    return {
      home: (context) => const HomePage(),
      liteUserList: (context) => const LiteUserListPage(),
    };
  }
}
