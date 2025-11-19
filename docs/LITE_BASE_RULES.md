# Lite 模版基础约定（零依赖）

## 目标
- 不引入任何第三方状态管理器依赖（GetX/Provider/Riverpod 等）。
- 统一命名与 API 对齐 flu-core：`ViewState`、`BaseViewModel`、`BaseListViewModel`、`BasePage`、`BaseListPage`、`StatusViewsTheme`。
- 用户下载后即可运行；通过 CLI 创建时，同步最新的 Base 能力到项目源码内（复制而非包依赖）。

## 原则
- 零依赖：仅使用原生 `ChangeNotifier`。
- 界面级状态由 BasePage/BaseListPage 托管（Loading/Error/Empty/Success）。
- 局部/动作级刷新不切换 `ViewState`；使用布尔标记或局部监听仅刷新分区。

## 文件清单（Lite Base，命名对齐 flu-core）
- `lib/base/base_viewmodel.dart`：`ViewState` + `BaseViewModel`（`setState/setRefreshing/notifyListeners/onInit/refresh`）。
- `lib/base/base_list_viewmodel.dart`：`BaseListViewModel<T>`（首屏/刷新/加载更多/分页重置/局部失败态）。
- `lib/base/base_page.dart`：`BasePage/State`（AppBar/状态切换/成功态容器，`enableRefresh/refreshWrapperBuilder`）。
- `lib/base/base_list_page.dart`：在 `BasePage` 上扩展列表体与触底加载，底部 Footer 支持 Loading/失败重试/没有更多。
- `lib/base/theme/status_views_theme.dart`：全局 Loading/Error/Empty/LoadMore 的主题扩展。
- `lib/base/vm_listener.dart`：局部监听组件（仅绑定 `ChangeNotifier`），实现“只刷新分区”。

## CLI 同步流程（复制到项目源码）
1. 创建 lite 项目：
   - 将上述 Base 与主题文件复制到新项目的 `lib/base/` 与 `lib/base/theme/` 下。
   - 生成最小示例页与 VM（普通页/列表页），演示首屏/刷新/加载更多。
2. 同步更新（可选命令：`flu-cli sync-lite-base`）：
   - 将最新的 Base 文件变更同步到项目（保持命名与 API 对齐 flu-core）。
   - 若 flu-core 新增能力（如 Footer 主题），按零依赖策略适配到 lite 源码（不引入外部包）。
3. 升级到状态管理器（进阶模板）：
   - 通过 CLI 生成适配器与示例（GetX/Provider/Riverpod），业务 VM/页面保持不变。
   - 初始化改为对应状态器；`BaseViewModel/BaseListViewModel` 仍对齐 API。

## 只刷新部分 UI 的约定
- 保持整页 `ViewState.success`；动作级/分区刷新：
  - 使用 `VmListener(vm: ..., builder: ...)` 或 `AnimatedBuilder(animation: vm, ...)` 包裹分区子树；
  - 或在成功态内容中使用 `Stack` 叠层展示局部 Loading；
  - 需要遮罩的动作使用 `showLoadingDialog()/hideLoadingDialog()`。

## 验收清单
- [ ] 项目不包含任何第三方状态管理器依赖。
- [ ] Base 文件与 API 命名对齐 flu-core；示例可运行。
- [ ] 普通页与列表页仅需实现 1–2 个方法即可工作。
- [ ] 文档规则随 CLI 一并生成，后续同步不破坏零依赖原则。