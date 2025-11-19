import 'package:flutter/material.dart';

import 'base_list_viewmodel.dart';
import 'base_page.dart';
import 'theme/status_views_theme.dart';

/// 列表页面基类（函数级注释）
///
/// - 与 flu-core 对齐：在 BasePage 上扩展列表体与触底加载
abstract class BaseListPage<T, VM extends BaseListViewModel<T>>
    extends BasePage<VM> {
  /// 构造函数（函数级注释）
  const BaseListPage({super.key});

  /// 创建 ViewModel（函数级注释）
  @override
  VM createViewModel();

  /// 渲染单个条目（函数级注释）
  Widget buildItem(BuildContext context, VM vm, T item, int index);

  /// 可选：头部、尾部（函数级注释）
  Widget? buildHeader(BuildContext context, VM vm) => null;
  Widget? buildFooter(BuildContext context, VM vm) => null;

  /// 自动触底加载（函数级注释）
  bool get enableAutoLoadMore => true;

  /// 触底阈值（函数级注释）
  double get loadMoreThreshold => 100;

  @override
  State<BaseListPage<T, VM>> createState() => _BaseListPageState<T, VM>();
}

class _BaseListPageState<T, VM extends BaseListViewModel<T>>
    extends BasePageState<VM, BaseListPage<T, VM>> {
  final ScrollController _controller = ScrollController();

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

  void _onScroll() {
    if (!widget.enableAutoLoadMore) return;
    if (!_controller.hasClients) return;
    final max = _controller.position.maxScrollExtent;
    final offset = _controller.offset;
    if (offset >= max - widget.loadMoreThreshold) {
      viewModel.loadMore();
    }
  }

  @override
  Widget buildContent(BuildContext context) {
    final vm = viewModel;
    final theme = Theme.of(context).extension<StatusViewsTheme>();

    final list = ListView.builder(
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

          final globalFooter = theme?.loadMoreBuilder?.call(ctx, vm.hasMore);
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

    return list;
  }
}
