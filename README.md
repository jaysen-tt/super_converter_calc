# 超级转换器 (Super Converter)

一款支持 iOS 和 Android 的现代单位转换计算器。

## 特性

- **多功能转换**：支持长度、重量、温度、面积、体积等多种单位。
- **实时计算**：在输入的同时进行数学计算，结果直接参与转换。
- **极简设计**：采用 Glassmorphism（玻璃拟态）和现代深色主题，视觉体验极佳。
- **历史记录**：自动保存计算历史，随时查看。
- **买断制**：设计为一次性付费应用。

## 技术栈

- **Flutter**: 跨平台 UI 框架
- **Provider**: 状态管理
- **Hive**: 本地数据存储 (NoSQL)
- **Math Expressions**: 表达式解析引擎
- **Glassmorphism**: 现代 UI 效果

## 如何运行

1. 确保已安装 Flutter SDK。
2. 克隆或下载本项目。
3. 运行 `flutter pub get` 获取依赖。
4. 连接设备或模拟器。
5. 运行 `flutter run`。

## 目录结构

- `lib/core`: 核心配置 (主题、常量)
- `lib/models`: 数据模型
- `lib/providers`: 状态管理逻辑
- `lib/screens`: 页面
- `lib/services`: 服务 (数据存储)
- `lib/widgets`: 可复用组件

## 交付

本项目代码完整，包含了所有核心逻辑和 UI 实现。
iOS 和 Android 的原生配置文件夹 (`ios/`, `android/`) 需要通过 `flutter create .` 生成。

