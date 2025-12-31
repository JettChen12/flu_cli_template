/// 存储键常量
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
