import 'package:flutter/material.dart';

import '../core/base/base_list_page.dart';
import '../viewmodels/index.dart';

class LiteUserListPage extends BaseListPage<LiteUser, LiteUserListVM> {
  const LiteUserListPage({super.key});

  @override
  State<LiteUserListPage> createState() => _LiteUserListPageState();
}

class _LiteUserListPageState
    extends BaseListPageState<LiteUser, LiteUserListVM, LiteUserListPage> {
  // ==================== UI 配置 ====================
  @override
  String get title => '用户列表示例';

  // ==================== ViewModel ====================
  @override
  LiteUserListVM createViewModel() => LiteUserListVM();

  // ==================== 列表渲染 ====================
  @override
  Widget buildItem(BuildContext context, LiteUser item, int index) {
    return ListTile(
      title: Text(item.name),
      subtitle: Text('索引：$index'),
    );
  }
}
