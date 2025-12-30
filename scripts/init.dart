// ignore_for_file: avoid_print

import 'dart:io';

/// Flu Template 初始化脚本
void main() async {
  print('🚀 Flu Template 初始化工具');
  print('─────────────────────────────────────');

  try {
    final projectName = Directory.current.path.split(Platform.pathSeparator).last;

    // 1. 确保 pubspec.yaml 存在并替换项目名
    await _ensurePubspecExists(projectName);

    // 2. 替换其它文件中的项目名
    await _replaceProjectNames(projectName);

    // 3. 自动执行 flutter pub get
    await _runPubGet();

    print('🎉 初始化成功！');
    print('  flutter run');
  } catch (e) {
    print('❌ 错误: $e');
    exit(1);
  }
}

Future<void> _ensurePubspecExists(String projectName) async {
  if (File('pubspec.yaml').existsSync()) {
    print('ℹ️  pubspec.yaml 已存在，跳过生成');
    return;
  }

  final templateFile = File('pubspec.yaml.template');
  if (!templateFile.existsSync()) {
    throw Exception('未找到 pubspec.yaml.template，请确保在项目根目录运行此脚本');
  }

  print('📝 正在根据模板生成 pubspec.yaml (项目名: $projectName)...');

  var content = await templateFile.readAsString();
  content = content.replaceAll('{{projectName}}', projectName);

  await File('pubspec.yaml').writeAsString(content);
  print('   ✓ pubspec.yaml 生成完毕');
}

Future<void> _replaceProjectNames(String projectName) async {
  final filesToFix = [
    'lib/app.dart',
    'lib/core/constants/app_constants.dart',
  ];

  for (final path in filesToFix) {
    final file = File(path);
    if (file.existsSync()) {
      print('📝 正在更新 $path...');
      var content = await file.readAsString();
      content = content.replaceAll('Flutter App', projectName);
      await file.writeAsString(content);
      print('   ✓ $path 更新完毕');
    }
  }
}

Future<void> _runPubGet() async {
  print('📦 正在执行 flutter pub get...');
  final result = await Process.run('flutter', ['pub', 'get']);
  if (result.exitCode != 0) {
    print(result.stdout);
    print(result.stderr);
    throw Exception('flutter pub get 执行失败');
  }
  print('   ✓ 依赖获取完毕');
}
