# Flu Template - Lite

轻量级 Flutter 模板，适合小型项目和快速原型开发。

## 特点

-   ✅ 最小依赖，快速启动
-   ✅ 单文件结构，适合小型项目
-   ✅ Material 3 设计
-   ✅ MVVM 架构

## 使用方式

### 方式 1: 通过 flu-cli 创建项目（推荐）

```bash
# 安装 flu-cli
npm install -g flu-cli

# 创建项目
flu-cli new my_app --template lite
cd my_app
flutter run
```

### 方式 2: 直接 clone 模板仓库

```bash
# Clone 仓库
git clone https://gitee.com/flu-org/template-lite.git my_app
cd my_app

# 初始化（创建 pubspec.yaml）
./init.sh

# 或手动初始化
cp pubspec.yaml.template pubspec.yaml
sed -i '' 's/{{projectName}}/my_app/g' pubspec.yaml
flutter pub get

# 运行
flutter run
```

## 项目结构

```
lib/
├── main.dart           # 应用入口
├── app.dart            # 应用配置
├── pages/              # 页面
├── viewmodels/         # 视图模型
├── widgets/            # 简单组件
├── components/         # 复合组件
├── services/           # 业务服务
├── models/             # 数据模型
├── config/             # 配置
└── utils/              # 工具类
```

📖 查看 [详细架构说明](./STRUCTURE.md)

## 开发指南

### 添加新页面

```bash
# 使用 flu-cli（如果在 flu-cli 项目中）
flu-cli add page profile

# 手动创建
# 1. 创建 lib/pages/profile_page.dart
# 2. 创建 lib/viewmodels/profile_view_model.dart
# 3. 在 lib/app.dart 中添加路由
```

### 添加新服务

```bash
# 创建 lib/services/xxx_service.dart
# 在 ViewModel 中注入使用
```

## 常见问题

**Q: 如何管理状态？**
A: 推荐使用 Provider 或 GetX，在 ViewModel 中管理状态。

**Q: 如何处理网络请求？**
A: 在 Service 层封装 API 调用，ViewModel 调用 Service。

**Q: 如何组织路由？**
A: 在 `lib/config/routes.dart` 中统一管理路由。

## 相关链接

-   [Flu CLI 文档](https://gitee.com/flu-org/flu-cli-docs)
-   [Flutter 官方文档](https://flutter.dev)
-   [MVVM 架构指南](https://gitee.com/flu-org/flu-cli-docs/guide/architecture)
