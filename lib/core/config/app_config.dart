import 'package:flutter/foundation.dart';

import '../storage/storage_keys.dart';
import '../storage/storage_util.dart';

/// 应用常量
class AppConstants {
  AppConstants._();

  static const String appName = 'Flutter App';
  static const String appVersion = '1.0.0';
  static const String apiBaseUrl = 'https://api.example.com';
  static const int apiTimeout = 30000;
  static const int pageSize = 20;
}

/// 应用配置
///
/// 统一管理应用配置和生命周期状态
///
/// 使用示例：
/// ```dart
/// void main() async {
///   WidgetsFlutterBinding.ensureInitialized();
///   await AppConfig.init();
///   runApp(const App());
/// }
/// ```
class AppConfig {
  static AppConfig? _instance;
  static AppConfig get I => _instance!;

  // ==================== 配置 ====================

  /// API 基础地址
  final String apiBaseUrl;

  /// 连接超时时间
  final Duration connectTimeout;

  /// 接收超时时间
  final Duration receiveTimeout;

  /// 是否启用日志
  final bool enableLog;

  // ==================== 生命周期状态 ====================

  /// 是否首次启动
  final bool isFirstLaunch;

  /// 是否更新后首次启动
  final bool isFirstLaunchAfterUpdate;

  /// 当前版本号
  final String currentVersion;

  /// 上一个版本号
  final String previousVersion;

  AppConfig._({
    required this.apiBaseUrl,
    required this.connectTimeout,
    required this.receiveTimeout,
    required this.enableLog,
    required this.isFirstLaunch,
    required this.isFirstLaunchAfterUpdate,
    required this.currentVersion,
    required this.previousVersion,
  });

  /// 初始化应用配置
  ///
  /// 必须在应用启动时调用（runApp 之前）
  static Future<void> init({
    String? apiBaseUrl,
    Duration connectTimeout = const Duration(milliseconds: AppConstants.apiTimeout),
    Duration receiveTimeout = const Duration(milliseconds: AppConstants.apiTimeout),
    bool? enableLog,
  }) async {
    // 1. 初始化存储
    await StorageUtil.init();

    // 2. 获取版本信息
    const currentVersion = AppConstants.appVersion;
    final previousVersion =
        StorageUtil.getString(StorageKeys.appVersion) ?? '';

    // 3. 判断启动状态
    final isFirstLaunch = !StorageUtil.containsKey(StorageKeys.isFirstLaunch);
    final isFirstLaunchAfterUpdate =
        previousVersion.isNotEmpty && previousVersion != currentVersion;

    // 4. 更新存储
    if (isFirstLaunch) {
      await StorageUtil.setBool(StorageKeys.isFirstLaunch, false);
    }
    await StorageUtil.setString(StorageKeys.appVersion, currentVersion);

    // 5. 创建实例
    _instance = AppConfig._(
      apiBaseUrl: apiBaseUrl ?? AppConstants.apiBaseUrl,
      connectTimeout: connectTimeout,
      receiveTimeout: receiveTimeout,
      enableLog: enableLog ?? kDebugMode,
      isFirstLaunch: isFirstLaunch,
      isFirstLaunchAfterUpdate: isFirstLaunchAfterUpdate,
      currentVersion: currentVersion,
      previousVersion: previousVersion,
    );

    _printInitLog();
  }

  static void _printInitLog() {
    if (!_instance!.enableLog) return;
    debugPrint('┌─────────────────────────────────────');
    debugPrint('│ AppConfig 初始化完成');
    debugPrint('│ API: ${_instance!.apiBaseUrl}');
    debugPrint('│ 版本: ${_instance!.currentVersion}');
    debugPrint('│ 首次启动: ${_instance!.isFirstLaunch}');
    debugPrint('│ 更新后首次: ${_instance!.isFirstLaunchAfterUpdate}');
    debugPrint('└─────────────────────────────────────');
  }

  /// 是否已初始化
  static bool get isInitialized => _instance != null;
}
