import 'package:flutter/material.dart';

import 'base_list_viewmodel.dart';
import 'base_page.dart';
import 'theme/status_views_theme.dart';

/// 列表页面基类：在 BasePage 基础上扩展列表体与触底加载能力
abstract class BaseListPage<T, VM extends BaseListViewModel<T>>
    extends BasePage<VM> {
  /// 构造函数
  const BaseListPage({super.key});

  /// 子类必须实现：创建 ViewModel 实例
  VM createListViewModel();

  /// 渲染单个条目
  Widget buildItem(BuildContext context, VM vm, T item, int index);

  /// 可选：头部、尾部、状态页覆盖（函数级注释）

  /// 构建成功态的列表体（函数级注释）
  /// 返回 null 使用默认 ListView.builder；可自定义 SliverList/GridView 等容器
  Widget? buildListWidget(BuildContext context, VM vm) => null;
  Widget? buildHeader(BuildContext context, VM vm) => null;
  Widget? buildFooter(BuildContext context, VM vm) => null;
  Widget? buildLoading(BuildContext context, VM vm) => null;
  Widget? buildError(BuildContext context, VM vm, String? msg) => null;
  Widget? buildEmpty(BuildContext context, VM vm) => null;

  /// 可选：替换底部“加载更多”视图
  Widget? loadMoreFooterBuilder(
    BuildContext context,
    VM vm,
    bool hasMore,
    bool isLoadingMore,
  ) =>
      null;

  /// 刷新容器包裹（用于接入第三方刷新库）
  Widget refreshWrapperBuilder(BuildContext context, Widget child, VM vm) =>
      child;

  /// 列表体外层包裹（函数级注释）
  /// 用于添加 Scrollbar、NotificationListener、吸顶 Header 等额外结构
  Widget listWrapperBuilder(BuildContext context, Widget list, VM vm) => list;

  /// 提供自定义 ScrollController（函数级注释）
  /// 返回 null 使用内部控制器；非空时由外部管理其生命周期
  ScrollController? provideScrollController(BuildContext context, VM vm) =>
      null;

  /// 滚动事件回调（函数级注释）
  /// 可用于自定义触底策略或滚动埋点
  void onScroll(BuildContext context, ScrollPosition position, VM vm) {}

  /// 是否启用自动触底加载
  bool get enableAutoLoadMore => true;

  /// 触底阈值
  double get loadMoreThreshold => 100;

  /// 是否启用下拉刷新（透传到 BasePageState）
  bool get enableRefresh => false;

  @override
  State<BaseListPage<T, VM>> createState() => _BaseListPageState<T, VM>();
}

class _BaseListPageState<T, VM extends BaseListViewModel<T>>
    extends BasePageState<VM, BaseListPage<T, VM>> {
  late final ScrollController _controller =
      widget.provideScrollController(context, viewModel) ?? ScrollController();

  /// 创建 ViewModel（使用注入的实例）
  @override
  VM createViewModel() => widget.createListViewModel();

  /// 页面是否为空：依据列表数据判断
  @override
  bool get isEmptyContent => viewModel.items.isEmpty;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onScroll);
  }

  @override
  void dispose() {
    _controller.removeListener(_onScroll);
    _controller.dispose();
    super.dispose();
  }

  /// 触底检测：接近底部时尝试加载更多
  void _onScroll() {
    widget.onScroll(context, _controller.position, viewModel);
    if (!widget.enableAutoLoadMore) return;
    if (!_controller.hasClients) return;
    final max = _controller.position.maxScrollExtent;
    final offset = _controller.offset;
    if (offset >= max - widget.loadMoreThreshold) {
      viewModel.loadMore();
    }
  }

  /// 构建成功态内容：列表 + 底部 Footer
  @override
  Widget buildContent(BuildContext context) {
    Widget body = _buildListWidget();
    if (widget.enableRefresh) {
      body = widget.refreshWrapperBuilder(context, body, viewModel);
    }
    return body;
  }

  /// 构建列表视图：支持自定义或默认实现
  Widget _buildListWidget() {
    final vm = viewModel;
    final theme = Theme.of(context).extension<StatusViewsTheme>();
    final list = widget.buildListWidget(context, vm) ??
        ListView.builder(
          controller: _controller,
          itemCount: vm.items.length + 1,
          itemBuilder: (ctx, i) {
            if (i == 0) {
              final header = widget.buildHeader(ctx, vm);
              if (header != null) return header;
            }
            final last = i == vm.items.length;
            if (last) {
              final localFooter = widget.buildFooter(ctx, vm);
              if (localFooter != null) return localFooter;

              if (vm.loadMoreFailed) {
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        vm.loadMoreError?.toString() ?? '加载更多失败',
                        style: const TextStyle(color: Colors.red),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: vm.loadMore,
                        child: const Text('重试'),
                      ),
                    ],
                  ),
                );
              }

              final globalFooter =
                  theme?.loadMoreBuilder?.call(ctx, vm.hasMore);
              if (globalFooter != null) return globalFooter;

              return Padding(
                padding: const EdgeInsets.all(16),
                child: Center(
                  child: vm.hasMore
                      ? const CircularProgressIndicator()
                      : const Text('没有更多了'),
                ),
              );
            }
            final item = vm.items[i];
            return widget.buildItem(ctx, vm, item, i);
          },
        );
    return widget.listWrapperBuilder(context, list, vm);
  }
}
