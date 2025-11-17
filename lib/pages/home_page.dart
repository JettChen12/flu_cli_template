import 'package:flutter/material.dart';
import '../viewmodels/home_viewmodel.dart';
import '../widgets/counter_display_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _viewModel = HomeViewModel();

  @override
  void initState() {
    super.initState();
    _viewModel.addListener(_onViewModelChanged);
  }

  @override
  void dispose() {
    _viewModel.removeListener(_onViewModelChanged);
    _viewModel.dispose();
    super.dispose();
  }

  void _onViewModelChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('首页'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '欢迎使用 Lite 模板',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            CounterDisplayWidget(counter: _viewModel.counter),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _viewModel.increment,
              icon: const Icon(Icons.add),
              label: const Text('增加'),
            ),
          ],
        ),
      ),
    );
  }
}
