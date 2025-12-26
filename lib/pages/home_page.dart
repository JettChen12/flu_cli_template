import 'package:flutter/material.dart';
import '../core/base/base_page.dart';
import '../config/routes.dart';
import '../viewmodels/home_viewmodel.dart';
import '../widgets/counter_display_widget.dart';

class HomePage extends BasePage<HomeViewModel> {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends BasePageState<HomeViewModel, HomePage> {
  // ==================== UI 配置 ====================
  @override
  String get title => '首页';

  // ==================== ViewModel ====================
  @override
  HomeViewModel createViewModel() => HomeViewModel();

  // ==================== UI 构建 ====================
  @override
  Widget buildContent(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            '欢迎使用 Lite 模板',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 40),
          CounterDisplayWidget(counter: viewModel.counter),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: viewModel.increment,
            icon: const Icon(Icons.add),
            label: const Text('增加'),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.liteUserList),
            child: const Text('去用户列表'),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.gallery),
            child: const Text('照片画廊（网络层示例）'),
          ),
        ],
      ),
    );
  }
}
