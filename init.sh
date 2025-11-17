#!/bin/bash

# 模板初始化脚本
# 用于直接 clone 模板仓库后的本地开发

echo "🔧 初始化 Flutter 模板..."

# 检查 pubspec.yaml 是否存在
if [ -f "pubspec.yaml" ]; then
  echo "✅ pubspec.yaml 已存在"
else
  echo "📝 从 pubspec.yaml.template 创建 pubspec.yaml..."
  
  if [ -f "pubspec.yaml.template" ]; then
    # 复制 .template 文件并替换占位符为默认值
    sed 's/{{projectName}}/flu_template_lite/g' pubspec.yaml.template > pubspec.yaml
    echo "✅ pubspec.yaml 创建成功"
  else
    echo "❌ 错误: pubspec.yaml.template 不存在"
    exit 1
  fi
fi

# 安装依赖
echo ""
echo "📦 安装 Flutter 依赖..."
flutter pub get

echo ""
echo "✨ 初始化完成！"
echo ""
echo "现在你可以运行："
echo "  flutter run"
