import 'package:flutter/foundation.dart';

/// 页面状态（与 flu-core 保持一致）
enum ViewState { idle, loading, success, error }

class BaseViewModel extends ChangeNotifier {
  ViewState _state = ViewState.idle;
  String? _errorMessage;
  bool _isRefreshing = false;
  // ==================== Getters ====================
  /// 当前视图状态
  ViewState get state => _state;

  /// 错误信息
  String? get errorMessage => _errorMessage;

  /// 是否正在加载
  bool get isLoading => _state == ViewState.loading;

  /// 是否加载失败
  bool get isError => _state == ViewState.error;

  /// 是否加载成功
  bool get isSuccess => _state == ViewState.success;

  /// 是否空闲状态
  bool get isIdle => _state == ViewState.idle;

  /// 是否正在刷新

  bool get isRefreshing => _isRefreshing;
  // ==================== 状态设置 ====================
  /// 设置视图状态
  ///
  /// [state] 新的状态
  /// [error] 错误信息（仅在 error 状态时有效）
  void setState(ViewState state, {String? error}) {
    _state = state;
    _errorMessage = error;
    notifyListeners();
  }

  /// 设置刷新状态
  void setRefreshing(bool refreshing) {
    _isRefreshing = refreshing;
    notifyListeners();
  }

  @override
  void notifyListeners() {
    super.notifyListeners();
  }

  /// 通知数据变化（函数级注释）
  ///
  /// - 仅用于局部刷新，避免整页重建
  void notifyDataChange() {
    notifyListeners();
  }

  // ==================== 生命周期 ====================
  /// 初始化钩子（函数级注释）
  Future<void> onInit() async {
    // 子类可以重写此方法进行初始化
  }

  /// 刷新钩子（函数级注释）
  Future<void> refreshData() async {
    // 子类可以重写此方法实现刷新逻辑
  }

  /// 释放资源（函数级注释）
  @override
  void dispose() {
    super.dispose();
  }
}
