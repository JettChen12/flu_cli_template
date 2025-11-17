# Lite 模板 - 项目结构说明

## 概述

Lite 模板是最精简的 Flutter MVVM 架构模板，适合小型项目和快速原型开发。

## 项目结构

```
lib/
├── 📄 main.dart           # 应用入口
├── 📄 app.dart            # 应用配置
├── 📁 pages/              # 页面
├── 📁 viewmodels/         # 视图模型
├── 📁 widgets/            # 简单组件
├── 📁 components/         # 复合组件
├── 📁 services/           # 业务服务
├── 📁 models/             # 数据模型
├── 📁 config/             # 配置
└── 📁 utils/              # 工具类
```

## 目录说明

### 📄 main.dart

-   **作用**：应用程序入口文件
-   **职责**：
    -   初始化 Flutter 绑定
    -   运行应用
    -   全局错误处理（可选）

### 📄 app.dart

-   **作用**：应用配置文件
-   **职责**：
    -   MaterialApp 配置
    -   路由配置
    -   主题配置
    -   全局状态管理（可选）

### 📁 pages/

-   **作用**：存放所有页面级组件
-   **命名规范**：`xxx_page.dart`
-   **示例**：
    -   `home_page.dart` - 首页
    -   `detail_page.dart` - 详情页
    -   `settings_page.dart` - 设置页
-   **职责**：
    -   页面布局
    -   页面级状态管理
    -   调用 ViewModel

### 📁 viewmodels/

-   **作用**：存放视图模型（MVVM 架构核心）
-   **命名规范**：`xxx_view_model.dart`
-   **示例**：
    -   `home_view_model.dart` - 首页视图模型
    -   `user_view_model.dart` - 用户视图模型
-   **职责**：
    -   业务逻辑处理
    -   状态管理
    -   调用 Service 层
    -   数据转换

### 📁 widgets/

-   **作用**：存放简单的可复用组件
-   **命名规范**：`xxx_widget.dart`
-   **示例**：
    -   `custom_button_widget.dart` - 自定义按钮
    -   `loading_widget.dart` - 加载指示器
-   **职责**：
    -   单一功能组件
    -   无业务逻辑
    -   高度可复用

### 📁 components/

-   **作用**：存放复合组件（由多个 Widget 组成）
-   **命名规范**：`xxx_component.dart`
-   **示例**：
    -   `user_card_component.dart` - 用户卡片
    -   `product_list_component.dart` - 商品列表
-   **职责**：
    -   组合多个 Widget
    -   包含少量 UI 逻辑
    -   可复用的业务组件

### 📁 services/

-   **作用**：存放业务服务层
-   **命名规范**：`xxx_service.dart`
-   **示例**：
    -   `api_service.dart` - API 服务
    -   `storage_service.dart` - 本地存储服务
    -   `auth_service.dart` - 认证服务
-   **职责**：
    -   网络请求
    -   数据持久化
    -   第三方 SDK 封装
    -   业务逻辑封装

### 📁 models/

-   **作用**：存放数据模型
-   **命名规范**：`xxx_model.dart`
-   **示例**：
    -   `user_model.dart` - 用户模型
    -   `product_model.dart` - 商品模型
-   **职责**：
    -   数据结构定义
    -   JSON 序列化/反序列化
    -   数据验证

### 📁 config/

-   **作用**：存放配置文件
-   **示例**：
    -   `routes.dart` - 路由配置
    -   `theme.dart` - 主题配置
    -   `constants.dart` - 常量定义
    -   `env.dart` - 环境变量
-   **职责**：
    -   应用配置
    -   常量定义
    -   环境变量管理

### 📁 utils/

-   **作用**：存放工具类和辅助函数
-   **命名规范**：`xxx_util.dart`
-   **示例**：
    -   `date_util.dart` - 日期工具
    -   `string_util.dart` - 字符串工具
    -   `validator_util.dart` - 验证工具
-   **职责**：
    -   通用工具函数
    -   扩展方法
    -   辅助类

## 数据流向

```
User Action
    ↓
Page (UI)
    ↓
ViewModel (业务逻辑)
    ↓
Service (数据服务)
    ↓
Model (数据模型)
```

## 适用场景

-   ✅ 小型项目（< 10k 行代码）
-   ✅ 1-3 人团队
-   ✅ 快速原型开发
-   ✅ 个人项目
-   ✅ 学习 Flutter MVVM

## 优点

-   结构简单清晰
-   快速上手
-   易于理解
-   适合快速迭代

## 缺点

-   不适合大型项目
-   模块耦合度较高
-   扩展性有限
