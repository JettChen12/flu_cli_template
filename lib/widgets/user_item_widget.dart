import 'package:flutter/material.dart';

import '../viewmodels/index.dart';

class UserItemWidget extends StatelessWidget {
  // ------------------------------
  // 1. 外部配置参数（构造函数）
  // ------------------------------
  final User item;

  /// 构造函数
  const UserItemWidget({
    super.key,
    required this.item,
  });

  // ------------------------------
  // 2. UI构建（核心：根据参数渲染）
  // ------------------------------
  @override
  Widget build(BuildContext context) {
    Widget w = Row(
      children: [
        // 头像
        CircleAvatar(
          radius: 24,
          backgroundColor: const Color(0xFF667eea).withOpacity(0.1),
          child: Text(
            item.name[0].toUpperCase(),
            style: const TextStyle(
              color: Color(0xFF667eea),
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
        const SizedBox(width: 16),
        // 用户信息
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${item.name.toLowerCase().replaceAll(' ', '')}@example.com',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
        // 箭头图标
        Icon(
          Icons.chevron_right,
          color: Colors.grey[400],
        ),
      ],
    );
    w = Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: w,
    );
    return w;
  }

  // ------------------------------
  // 3. 辅助方法（UI计算/转换）
  // ------------------------------
}
