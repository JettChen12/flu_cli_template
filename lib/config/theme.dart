import 'package:flutter/material.dart';
import '../core/base/theme/status_views_theme.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.blue,
        brightness: Brightness.light,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
      ),
      extensions: const [
        StatusViewsTheme(
          loadingBuilder: _defaultLoading,
          errorBuilder: _defaultError,
          emptyBuilder: _defaultEmpty,
          loadMoreBuilder: _defaultLoadMore,
        ),
      ],
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.blue,
        brightness: Brightness.dark,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
      ),
      extensions: const [
        StatusViewsTheme(
          loadingBuilder: _defaultLoading,
          errorBuilder: _defaultError,
          emptyBuilder: _defaultEmpty,
          loadMoreBuilder: _defaultLoadMore,
        ),
      ],
    );
  }
}

/// 全局默认 Loading（函数级注释）
Widget _defaultLoading(BuildContext ctx) => const Center(child: CircularProgressIndicator());

/// 全局默认 Error（函数级注释）
Widget _defaultError(BuildContext ctx, String? msg) => Center(child: Text(msg ?? '加载失败'));

/// 全局默认 Empty（函数级注释）
Widget _defaultEmpty(BuildContext ctx) => const Center(child: Text('暂无数据'));

/// 全局默认 LoadMore（函数级注释）
Widget _defaultLoadMore(BuildContext ctx, bool hasMore) {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Center(
      child: hasMore ? const CircularProgressIndicator() : const Text('没有更多了'),
    ),
  );
}
