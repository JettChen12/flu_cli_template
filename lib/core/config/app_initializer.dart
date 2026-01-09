import 'app_config.dart';

/// 应用初始化器
///
/// 统一管理应用启动前的所有初始化逻辑
///
/// 使用示例:
/// ```dart
/// void main() async {
///   WidgetsFlutterBinding.ensureInitialized();
///   await AppInitializer.init();
///   runApp(const App());
/// }
/// ```
class AppInitializer {
  AppInitializer._();

  /// 初始化应用
  static Future<void> init({
    String? apiBaseUrl,
    bool? enableLog,
    bool useMockData = false,
  }) async {
    // 1. 初始化应用配置
    await AppConfig.init(
      apiBaseUrl: apiBaseUrl,
      enableLog: enableLog,
      useMockData: useMockData,
    );
    // 2. 其他初始化 (网络层、埋点、推送等)
    // 注意:当用户通过 CLI 生成项目且选择网络层时,
    // CLI 会自动注入网络初始化代码到这里
  }
}
