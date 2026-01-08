import 'package:flutter/material.dart';

import '../core/index.dart';
import '../viewmodels/index.dart';
import '../widgets/index.dart';

class UserListPage extends BaseListPage<User, UserListViewModel> {
  const UserListPage({super.key});

  @override
  State<UserListPage> createState() => _UserListPageState();
}

class _UserListPageState
    extends BaseListPageState<User, UserListViewModel, UserListPage> {
  // ==================== UI 配置 ====================
  @override
  String get title => '用户列表';

  @override
  bool get enableRefresh => true;

  // ==================== ViewModel ====================
  @override
  UserListViewModel createViewModel() => UserListViewModel();

  // ==================== 列表渲染 ====================
  @override
  Widget buildItem(BuildContext context, User item, int index) {
    final Widget body = UserItemWidget(item: item);
    return body;
  }
}
