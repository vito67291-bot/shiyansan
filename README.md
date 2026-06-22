# 实验三：Flutter应用结构、组件与文件网络功能实践

## 项目概述

本项目是《移动应用软件开发实训》课程的实验三，旨在实践 Flutter 应用结构、基础组件、布局组件、滚动组件、事件处理、动画效果、文件操作和网络请求等核心功能。

## 项目结构

```
shiyansan/
├── lib/
│   ├── main.dart                # 主入口文件
│   └── pages/
│       ├── home_page.dart       # 主页面，包含导航栏
│       ├── basic_widgets_page.dart  # 基础组件演示
│       ├── layout_page.dart     # 布局组件演示
│       ├── scroll_page.dart     # 滚动组件演示
│       ├── event_page.dart      # 事件处理演示
│       ├── animation_page.dart  # 动画效果演示
│       ├── file_page.dart       # 文件操作演示
│       ├── network_page.dart    # 网络请求演示
│       └── counter_page.dart    # 计数器演示
└── README.md                    # 项目说明文档
```

## 功能模块

| 模块 | 内容 |
|------|------|
| 基础组件 | Text、Button、Image、Icon、TextField、Checkbox、Switch、Radio、ProgressIndicator |
| 布局组件 | Row、Column、Stack、Container、Expanded、Padding、Align、Center |
| 滚动组件 | SingleChildScrollView、ListView、GridView、ListView.separated、CustomScrollView |
| 事件处理 | 点击、双击、长按、拖拽事件 |
| 动画效果 | AnimatedBuilder、AnimatedContainer、AnimatedOpacity、AnimationController |
| 文件操作 | 文件读写、目录遍历、使用 path_provider |
| 网络请求 | HTTP GET 请求、JSON 解析、使用 http 包 |
| 计数器 | 增、减、重置功能、状态显示 |

## 运行项目

```bash
# 进入项目目录
cd shiyansan

# 安装依赖
flutter pub get

# 运行项目（Chrome）
flutter run -d chrome

# 运行项目（Windows）
flutter run -d windows
```

## 技术要点

### 1. 基础组件
- Text：文本显示，支持样式、对齐、溢出处理
- ElevatedButton、TextButton、OutlinedButton：按钮组件
- Image：图片展示
- Icon：图标组件
- TextField：输入框组件

### 2. 布局组件
- Row：横向布局
- Column：纵向布局
- Stack：层叠布局
- Container：容器组件，支持 padding、margin、decoration
- Expanded：弹性布局

### 3. 滚动组件
- SingleChildScrollView：单子节点滚动
- ListView：列表组件
- GridView：网格组件

### 4. 事件处理
- GestureDetector：手势识别器
- 支持 onTap、onDoubleTap、onLongPress 等事件

### 5. 动画效果
- AnimationController：动画控制器
- AnimatedBuilder：通用动画构建器
- AnimatedContainer：容器属性动画
- AnimatedOpacity：透明度动画

### 6. 文件操作
- path_provider：获取应用文档目录
- dart:io：文件读写操作

### 7. 网络请求
- http 包：HTTP 请求
- json 解析：处理响应数据

## 核心代码示例

### 文件操作
```dart
final directory = await getApplicationDocumentsDirectory();
await File('${directory.path}/test.txt').writeAsString('内容');
String content = await File('${directory.path}/test.txt').readAsString();
```

### 网络请求
```dart
final response = await http.get(Uri.parse('https://api.example.com'));
final data = json.decode(response.body);
```

### 状态管理
```dart
setState(() {
  _count++;
});
```

## 参考文档

- Flutter 官方文档：https://docs.flutter.dev/
- 《Flutter实战·第二版》：https://book.flutterchina.club/

## 作者

Created for Flutter learning purposes.
