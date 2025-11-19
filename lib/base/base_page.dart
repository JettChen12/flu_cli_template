import 'package:flutter/material.dart';

import 'base_viewmodel.dart';
import 'theme/status_views_theme.dart';

/// 基础页面（函数级注释）
///
/// - 与 flu-core 保持一致的 API：统一 AppBar/状态页切换/成功态容器
abstract class BasePage<VM extends BaseViewModel> extends StatefulWidget {
  /// 构造函数（函数级注释）
  const BasePage({super.key});

  /// 创建 ViewModel（函数级注释）
  VM createViewModel();

  @override
  State<BasePage<VM>> createState();
}

/// 基础页面 State（函数级注释）
abstract class BasePageState<VM extends BaseViewModel, T extends BasePage<VM>>
    extends State<T> {
  late final VM viewModel;

  /// 是否显示 AppBar（函数级注释）
  bool get showAppBar => true;

  /// 标题（函数级注释）
  String get title => '';

  /// 操作按钮（函数级注释）
  List<Widget>? get actions => null;

  /// 是否显示返回按钮（函数级注释）
  bool? get showBackButton => null;

  /// 背景色（函数级注释）
  Color? get backgroundColor => null;

  /// 是否使用 SafeArea（函数级注释）
  bool get useSafeArea => true;

  /// 是否启用下拉刷新（函数级注释）
  bool get enableRefresh => false;

  /// 刷新容器包裹（函数级注释）
  Widget refreshWrapperBuilder(BuildContext context, Widget child, VM vm) =>
      child;

  /// 成功态内容（函数级注释）
  Widget buildContent(BuildContext context);

  /// 页面是否为空（函数级注释）
  bool get isEmptyContent => false;

  @override
  void initState() {
    super.initState();
    viewModel = widget.createViewModel();
    _setupListener();
    viewModel.onInit();
  }

  void _setupListener() {
    viewModel.addListener(_onViewModelChanged);
  }

  @override
  void dispose() {
    viewModel.removeListener(_onViewModelChanged);
    viewModel.dispose();
    super.dispose();
  }

  void _onViewModelChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    Widget body = _buildBody();

    if (enableRefresh) {
      body = refreshWrapperBuilder(context, body, viewModel);
    }

    if (useSafeArea) {
      body = SafeArea(child: body);
    }

    return Scaffold(
      appBar: showAppBar ? _buildAppBar() : null,
      backgroundColor: backgroundColor,
      body: body,
    );
  }

  PreferredSizeWidget? _buildAppBar() {
    return AppBar(
      title: Text(title),
      actions: actions,
      automaticallyImplyLeading: showBackButton ?? true,
    );
  }

  Widget _buildBody() {
    final theme = Theme.of(context).extension<StatusViewsTheme>();

    if (viewModel.isLoading) {
      final global = theme?.loadingBuilder?.call(context);
      return global ?? buildLoading();
    }

    if (viewModel.isError) {
      final global = theme?.errorBuilder?.call(context, viewModel.errorMessage);
      return global ?? buildError();
    }

    if (isEmptyContent) {
      final global = theme?.emptyBuilder?.call(context);
      return global ?? buildEmpty();
    }

    return buildContent(context);
  }

  /// Loading 视图（函数级注释）
  Widget buildLoading() => const Center(child: CircularProgressIndicator());

  /// 错误视图（函数级注释）
  Widget buildError() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text(viewModel.errorMessage ?? '加载失败',
              style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: viewModel.refresh,
            icon: const Icon(Icons.refresh),
            label: const Text('重试'),
          ),
        ],
      ),
    );
  }

  /// 空视图（函数级注释）
  Widget buildEmpty() => const Center(child: Text('暂无数据'));

  /// 显示 SnackBar（函数级注释）
  void showSnackBar(String message, {Duration? duration}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(message),
          duration: duration ?? const Duration(seconds: 2)),
    );
  }

  /// 显示 Loading Dialog（函数级注释）
  void showLoadingDialog({String? message}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(width: 16),
            Text(message ?? '加载中...'),
          ],
        ),
      ),
    );
  }

  /// 隐藏 Loading Dialog（函数级注释）
  void hideLoadingDialog() {
    if (mounted) Navigator.of(context).pop();
  }
}
