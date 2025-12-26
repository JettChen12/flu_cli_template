import 'package:flutter/material.dart';
import '../pages/index.dart';

class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String liteUserList = '/lite-user-list';
  static const String gallery = '/gallery';

  static Map<String, WidgetBuilder> get routes {
    return {
      home: (context) => const HomePage(),
      liteUserList: (context) => const LiteUserListPage(),
      gallery: (context) => const GalleryPage(),
    };
  }
}
