import '../core/base/base_list_viewmodel.dart';

/// 简单用户模型（函数级注释）
class LiteUser {
  /// 用户名
  final String name;

  /// 构造函数（函数级注释）
  const LiteUser(this.name);
}

/// 用户列表 VM（函数级注释）
///
/// - 继承 BaseListViewModel；实现分页数据获取方法
class LiteUserListVM extends BaseListViewModel<LiteUser> {
  /// 拉取一页数据（函数级注释）
  ///
  /// [page] 当前页码，从 1 开始；返回固定数量的模拟数据
  @override
  Future<List<LiteUser>> fetchPage({
    required int page,
    required int pageSize,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    const int maxPage = 3;
    if (page > maxPage) return const [];
    return List<LiteUser>.generate(
      pageSize,
      (i) => LiteUser('User ${(page - 1) * pageSize + i + 1}'),
    );
  }
}
