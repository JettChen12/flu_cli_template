import 'package:flutter/material.dart';

import '../router/navigator_util.dart';

/// Toast 工具类 - 基于 SnackBar 的全局实现
///
/// 优点：
/// 1. 零第三方依赖
/// 2. 无需 BuildContext，全局可调用
/// 3. Material Design 风格，支持操作按钮
/// 4. 自动清除旧消息，防止堆叠
class ToastUtil {
  /// 显示 Toast 消息
  ///
  /// [message] 提示消息
  /// [duration] 显示时长，默认 2 秒
  /// [showCloseIcon] 是否显示关闭图标，默认 true
  static void show(
    String message, {
    Duration duration = const Duration(seconds: 2),
    bool showCloseIcon = true,
  }) {
    if (message.isEmpty) return;

    final state = NavigatorUtil.scaffoldMessengerKey.currentState;
    if (state == null) {
      debugPrint('⚠️ 无法显示Toast, ScaffoldMessengerState为空: $message');
      return;
    }

    // 清除之前的 SnackBar，防止堆叠
    state.clearSnackBars();

    // 显示新的 SnackBar
    state.showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating, // 浮动样式
        duration: duration,
        showCloseIcon: showCloseIcon,
      ),
    );
  }

  /// 显示成功消息
  static void success(String message) {
    show(message);
  }

  /// 显示错误消息
  static void error(String message) {
    show(message);
  }

  /// 显示警告消息
  static void warning(String message) {
    show(message);
  }
}
