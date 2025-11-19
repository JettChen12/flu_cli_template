import 'package:flutter/foundation.dart';

/// 页面状态（与 flu-core 保持一致）
enum ViewState { idle, loading, success, error }

/// 基础 ViewModel（轻量版，命名与 flu-core 对齐）
class BaseViewModel extends ChangeNotifier {
  ViewState _state = ViewState.idle;
  String? _errorMessage;
  bool _isRefreshing = false;

  /// 获取当前视图状态（函数级注释）
  ViewState get state => _state;

  /// 是否正在加载（函数级注释）
  bool get isLoading => _state == ViewState.loading;

  /// 是否加载失败（函数级注释）
  bool get isError => _state == ViewState.error;

  /// 是否加载成功（函数级注释）
  bool get isSuccess => _state == ViewState.success;

  /// 是否空闲状态（函数级注释）
  bool get isIdle => _state == ViewState.idle;

  /// 错误信息（函数级注释）
  String? get errorMessage => _errorMessage;

  /// 局部刷新进行态（函数级注释）
  bool get isRefreshing => _isRefreshing;

  /// 局部刷新通道（Listenable），供 AnimatedBuilder/VmListener 绑定（函数级注释）

  /// 设置视图状态（函数级注释）
  void setState(ViewState state, {String? error}) {
    _state = state;
    _errorMessage = error;
    notifyListeners();
  }

  /// 设置局部刷新进行态（函数级注释）
  void setRefreshing(bool refreshing) {
    _isRefreshing = refreshing;
    notifyListeners();
  }

  /// 通知数据变化（函数级注释）
  ///
  /// - 仅用于局部刷新，避免整页重建
  void notifyDataChange() {}

  /// 初始化钩子（函数级注释）
  Future<void> onInit() async {}

  /// 刷新钩子（函数级注释）
  Future<void> refresh() async {}

  /// 释放资源（函数级注释）
  @override
  void dispose() {
    super.dispose();
  }
}
