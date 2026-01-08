import '../core/index.dart';

/// 简单用户模型
class User {
  /// 用户名
  final String name;

  /// 构造函数
  const User(this.name);
}

/// 用户列表 ViewModel
///
/// - 继承 BaseListViewModel；实现分页数据获取方法
class UserListViewModel extends BaseListViewModel<User> {
  /// 拉取一页数据
  ///
  /// [page] 当前页码，从 1 开始；返回固定数量的模拟数据
  @override
  Future<List<User>> fetchPage({
    required int page,
    required int pageSize,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    // 随机生成 3-10 之间的最大页数
    final int maxPage = 3 + (DateTime.now().millisecondsSinceEpoch % 8);
    if (page > maxPage) return const [];
    return List<User>.generate(
      pageSize,
      (i) => User('User ${(page - 1) * pageSize + i + 1}'),
    );
  }
}
