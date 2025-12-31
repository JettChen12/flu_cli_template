import 'package:flutter/material.dart';
import '../core/base/base_list_page.dart';
import '../viewmodels/index.dart';

class UserListPage extends BaseListPage<User, UserListViewModel> {
  const UserListPage({super.key});

  @override
  State<UserListPage> createState() => _UserListPageState();
}

class _UserListPageState
    extends BaseListPageState<User, UserListViewModel, UserListPage> {
  // ==================== UI 配置 ====================
  @override
  String get title => '用户列表示例';

  // ==================== ViewModel ====================
  @override
  UserListViewModel createViewModel() => UserListViewModel();

  // ==================== 列表渲染 ====================
  @override
  Widget buildItem(BuildContext context, User item, int index) {
    return ListTile(
      title: Text(item.name),
      subtitle: Text('索引：$index'),
      leading: CircleAvatar(
        child: Text('${index + 1}'),
      ),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('点击了：${item.name}')),
        );
      },
    );
  }
}
