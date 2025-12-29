// ignore_for_file: avoid_print

import 'dart:io';

/// Flu Template 初始化脚本
///
/// 用于添加可选功能模块（网络层、存储层、配置层）
///
/// 使用方式：
/// ```bash
/// dart scripts/init.dart
/// ```
void main() async {
  print('');
  print('🚀 Flu Template 初始化工具');
  print('─────────────────────────────────────');
  print('');

  // 检查是否在正确的目录
  if (!File('pubspec.yaml').existsSync()) {
    print('❌ 错误：请在项目根目录运行此脚本');
    exit(1);
  }

  // 询问是否需要网络层
  stdout.write('是否需要网络请求功能? (Y/n): ');
  final input = stdin.readLineSync()?.toLowerCase() ?? 'y';
  final needNetwork = input != 'n';

  if (needNetwork) {
    print('');
    print('📦 正在添加网络层...');

    try {
      // 1. 创建目录
      await _createDirectories();

      // 2. 创建文件
      await _createConfigFiles();
      await _createStorageFiles();
      await _createNetworkFiles();

      // 3. 更新 core/index.dart
      await _updateCoreIndex();

      // 4. 更新 pubspec.yaml
      await _updatePubspec();

      // 5. 更新 main.dart
      await _updateMainDart();

      print('');
      print('✅ 网络层添加完成！');
    } catch (e) {
      print('');
      print('❌ 初始化失败: $e');
      exit(1);
    }
  } else {
    print('');
    print('ℹ️  跳过网络层');
  }

  print('');
  print('🎉 初始化完成！');
  print('');
  print('下一步：');
  print('  flutter pub get');
  print('  flutter run');
  print('');
}

Future<void> _createDirectories() async {
  final dirs = [
    'lib/core/config',
    'lib/core/storage',
    'lib/core/network',
  ];

  for (final dir in dirs) {
    await Directory(dir).create(recursive: true);
    print('   ✓ 创建目录: $dir');
  }
}

Future<void> _createConfigFiles() async {
  // config/index.dart
  await File('lib/core/config/index.dart')
      .writeAsString('''export 'app_config.dart';
''');

  // config/app_config.dart
  await File('lib/core/config/app_config.dart')
      .writeAsString(_appConfigContent);
  print('   ✓ 创建: lib/core/config/');
}

Future<void> _createStorageFiles() async {
  // storage/index.dart
  await File('lib/core/storage/index.dart')
      .writeAsString('''export 'storage_keys.dart';
export 'storage_util.dart';
''');

  // storage/storage_keys.dart
  await File('lib/core/storage/storage_keys.dart')
      .writeAsString(_storageKeysContent);

  // storage/storage_util.dart
  await File('lib/core/storage/storage_util.dart')
      .writeAsString(_storageUtilContent);
  print('   ✓ 创建: lib/core/storage/');
}

Future<void> _createNetworkFiles() async {
  // network/index.dart
  await File('lib/core/network/index.dart')
      .writeAsString('''export 'http_util.dart';
''');

  // network/http_util.dart
  await File('lib/core/network/http_util.dart').writeAsString(_httpUtilContent);
  print('   ✓ 创建: lib/core/network/');
}

Future<void> _updateCoreIndex() async {
  const content = '''export 'base/index.dart';
export 'config/index.dart';
export 'network/index.dart';
export 'router/index.dart';
export 'storage/index.dart';
export 'theme/index.dart';
''';

  await File('lib/core/index.dart').writeAsString(content);
  print('   ✓ 更新: lib/core/index.dart');
}

Future<void> _updatePubspec() async {
  final file = File('pubspec.yaml');
  var content = await file.readAsString();

  // 检查是否已有 dio
  if (content.contains('dio:')) {
    print('   ℹ️  pubspec.yaml 已包含 dio');
    return;
  }

  // 在 cupertino_icons 后添加依赖
  content = content.replaceFirst(
    'cupertino_icons: ^1.0.8',
    '''cupertino_icons: ^1.0.8
    dio: ^5.4.0
    shared_preferences: ^2.2.2
    package_info_plus: ^5.0.1''',
  );

  await file.writeAsString(content);
  print(
    '   ✓ 更新: pubspec.yaml (添加 dio, shared_preferences, package_info_plus)',
  );
}

Future<void> _updateMainDart() async {
  const content = '''import 'package:flutter/material.dart';
import 'app.dart';
import 'core/config/app_config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 初始化应用配置
  await AppConfig.init(
    apiBaseUrl: 'https://www.wanandroid.com',
  );

  runApp(const App());
}
''';

  await File('lib/main.dart').writeAsString(content);
  print('   ✓ 更新: lib/main.dart');
}

// ==================== 文件内容模板 ====================

const _appConfigContent = r'''import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../storage/storage_util.dart';
import '../storage/storage_keys.dart';

/// 应用配置
///
/// 统一管理应用配置和生命周期状态
///
/// 使用示例：
/// ```dart
/// void main() async {
///   WidgetsFlutterBinding.ensureInitialized();
///   await AppConfig.init(apiBaseUrl: 'https://api.example.com');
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
    required String apiBaseUrl,
    Duration connectTimeout = const Duration(seconds: 30),
    Duration receiveTimeout = const Duration(seconds: 30),
    bool? enableLog,
  }) async {
    // 1. 初始化存储
    await StorageUtil.init();

    // 2. 获取版本信息
    final packageInfo = await PackageInfo.fromPlatform();
    final currentVersion = packageInfo.version;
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
      apiBaseUrl: apiBaseUrl,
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
''';

const _storageKeysContent = r'''/// 存储键常量
///
/// 统一管理所有本地存储的键名，避免硬编码
abstract class StorageKeys {
  // ==================== 应用相关 ====================

  /// 是否首次启动
  static const isFirstLaunch = 'app_is_first_launch';

  /// 当前应用版本（用于版本迁移）
  static const appVersion = 'app_version';

  // ==================== 用户相关 ====================

  /// 用户 Token
  static const userToken = 'user_token';

  /// 用户 ID
  static const userId = 'user_id';

  /// 是否已登录
  static const isLoggedIn = 'user_is_logged_in';

  // ==================== 设置相关 ====================

  /// 主题模式（light/dark/system）
  static const themeMode = 'setting_theme_mode';

  /// 语言
  static const language = 'setting_language';

  // ==================== 用户可扩展 ====================
  // 在此添加项目特定的键...
}
''';

const _storageUtilContent =
    r'''import 'package:shared_preferences/shared_preferences.dart';

/// 本地存储工具
///
/// 封装 SharedPreferences，提供类型安全的存取方法
class StorageUtil {
  static SharedPreferences? _prefs;

  /// 初始化（必须在使用前调用）
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get _instance {
    if (_prefs == null) {
      throw StateError('StorageUtil 未初始化，请先调用 StorageUtil.init()');
    }
    return _prefs!;
  }

  /// 是否已初始化
  static bool get isInitialized => _prefs != null;

  // ==================== String ====================

  static Future<bool> setString(String key, String value) =>
      _instance.setString(key, value);

  static String? getString(String key) => _instance.getString(key);

  static String getStringOrDefault(String key, {String defaultValue = ''}) =>
      _instance.getString(key) ?? defaultValue;

  // ==================== Int ====================

  static Future<bool> setInt(String key, int value) =>
      _instance.setInt(key, value);

  static int? getInt(String key) => _instance.getInt(key);

  static int getIntOrDefault(String key, {int defaultValue = 0}) =>
      _instance.getInt(key) ?? defaultValue;

  // ==================== Double ====================

  static Future<bool> setDouble(String key, double value) =>
      _instance.setDouble(key, value);

  static double? getDouble(String key) => _instance.getDouble(key);

  static double getDoubleOrDefault(String key, {double defaultValue = 0.0}) =>
      _instance.getDouble(key) ?? defaultValue;

  // ==================== Bool ====================

  static Future<bool> setBool(String key, bool value) =>
      _instance.setBool(key, value);

  static bool? getBool(String key) => _instance.getBool(key);

  static bool getBoolOrDefault(String key, {bool defaultValue = false}) =>
      _instance.getBool(key) ?? defaultValue;

  // ==================== StringList ====================

  static Future<bool> setStringList(String key, List<String> value) =>
      _instance.setStringList(key, value);

  static List<String>? getStringList(String key) =>
      _instance.getStringList(key);

  static List<String> getStringListOrDefault(
    String key, {
    List<String> defaultValue = const [],
  }) =>
      _instance.getStringList(key) ?? defaultValue;

  // ==================== 通用操作 ====================

  /// 删除指定键
  static Future<bool> remove(String key) => _instance.remove(key);

  /// 清空所有数据
  static Future<bool> clear() => _instance.clear();

  /// 是否包含指定键
  static bool containsKey(String key) => _instance.containsKey(key);

  /// 获取所有键
  static Set<String> getKeys() => _instance.getKeys();
}
''';

const _httpUtilContent = r'''import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../config/app_config.dart';

/// 网络请求工具类
///
/// 自动从 AppConfig 读取配置
///
/// 使用示例：
/// ```dart
/// class UserService {
///   final _http = HttpUtil();
///
///   Future<User> getUser(String id) async {
///     final data = await _http.get('/users/$id');
///     return User.fromJson(data);
///   }
/// }
/// ```
class HttpUtil {
  static final HttpUtil _instance = HttpUtil._internal();
  factory HttpUtil() => _instance;

  late Dio _dio;
  bool _initialized = false;
  ResponseParser? _responseParser;

  HttpUtil._internal();

  /// 获取 Dio 实例（懒加载）
  Dio get dio {
    if (!_initialized) {
      _initDio();
    }
    return _dio;
  }

  /// 初始化 Dio
  void _initDio() {
    final config = AppConfig.I;

    _dio = Dio(BaseOptions(
      baseUrl: config.apiBaseUrl,
      connectTimeout: config.connectTimeout,
      receiveTimeout: config.receiveTimeout,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    // 日志拦截器
    if (config.enableLog) {
      _dio.interceptors.add(LogInterceptor(
        requestBody: true,
        responseBody: true,
        requestHeader: false,
        responseHeader: false,
        error: true,
        logPrint: (obj) => debugPrint(obj.toString()),
      ));
    }

    _initialized = true;
  }

  /// 添加拦截器
  void addInterceptor(Interceptor interceptor) {
    dio.interceptors.add(interceptor);
  }

  /// 设置自定义响应解析器
  void setResponseParser(ResponseParser parser) {
    _responseParser = parser;
  }

  /// 创建取消令牌
  CancelToken createCancelToken() => CancelToken();

  /// GET 请求
  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return _parseResponse<T>(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// POST 请求
  Future<T> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return _parseResponse<T>(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// PUT 请求
  Future<T> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return _parseResponse<T>(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// DELETE 请求
  Future<T> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return _parseResponse<T>(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// 下载文件
  Future<void> download(
    String url,
    String savePath, {
    ProgressCallback? onReceiveProgress,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
  }) async {
    try {
      await dio.download(
        url,
        savePath,
        onReceiveProgress: onReceiveProgress,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// 上传文件
  Future<T> upload<T>(
    String path,
    FormData data, {
    ProgressCallback? onSendProgress,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await dio.post(
        path,
        data: data,
        onSendProgress: onSendProgress,
        cancelToken: cancelToken,
      );
      return _parseResponse<T>(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// 解析响应
  T _parseResponse<T>(dynamic json) {
    // 使用自定义解析器
    if (_responseParser != null) {
      return _responseParser!(json);
    }

    // 默认解析逻辑
    if (json is Map &&
        (json.containsKey('code') || json.containsKey('errorCode'))) {
      final code = json['code'] ?? json['errorCode'];
      final message = json['message'] ?? json['errorMsg'] ?? '服务器错误';
      if (code == 200 || code == 0) {
        return json['data'] as T;
      } else {
        throw ServerException(message, code: code is int ? code : null);
      }
    }

    // RESTful 格式：直接返回数据
    return json as T;
  }

  /// 错误处理
  Exception _handleError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return NetworkException('连接超时，请检查网络');
      case DioExceptionType.sendTimeout:
        return NetworkException('请求超时，请稍后重试');
      case DioExceptionType.receiveTimeout:
        return NetworkException('响应超时，请稍后重试');
      case DioExceptionType.badResponse:
        return ServerException('服务器错误 (${e.response?.statusCode})');
      case DioExceptionType.cancel:
        return NetworkException('请求已取消');
      case DioExceptionType.connectionError:
        return NetworkException('网络连接失败');
      default:
        return NetworkException(e.message ?? '未知错误');
    }
  }
}

/// 网络异常
class NetworkException implements Exception {
  final String message;
  NetworkException(this.message);

  @override
  String toString() => message;
}

/// 服务器异常
class ServerException implements Exception {
  final String message;
  final int? code;

  ServerException(this.message, {this.code});

  @override
  String toString() => code != null ? '[$code] $message' : message;
}

/// 响应解析器类型定义
typedef ResponseParser = T Function<T>(dynamic json);
''';
