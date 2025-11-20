import 'package:flutter/material.dart';

import '../base/base_list_page.dart';
import '../viewmodels/index.dart';

class LiteUserListPage extends BaseListPage<LiteUser, LiteUserListVM> {
  const LiteUserListPage({super.key});

  /// 创建 VM（函数级注释）
  @override
  LiteUserListVM createListViewModel() => LiteUserListVM();

  /// 页面标题（函数级注释）
  @override
  String get title => '用户列表示例';

  /// 渲染单个条目（函数级注释）
  @override
  Widget buildItem(
    BuildContext context,
    LiteUserListVM vm,
    LiteUser item,
    int index,
  ) {
    return ListTile(title: Text(item.name), subtitle: Text('索引：$index'));
  }
}
