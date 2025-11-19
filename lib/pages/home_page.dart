import 'package:flutter/material.dart';
import '../base/base_page.dart';
import '../viewmodels/home_viewmodel.dart';
import '../widgets/counter_display_widget.dart';

class HomePage extends BasePage<HomeViewModel> {
  const HomePage({super.key});
  @override
  HomeViewModel createViewModel() => HomeViewModel();

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends BasePageState<HomeViewModel, HomePage> {
  @override
  String get title => '首页';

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
        ],
      ),
    );
  }
}
