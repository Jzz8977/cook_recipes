# 🎨 主题系统使用指南

## 📖 概述

这个项目实现了一个完整的明暗主题切换系统，包含了状态管理、主题配置和多种切换方式。以下是详细的学习指南。

## 🏗️ 架构设计

### 1. 主题管理器 (ThemeManager)
```dart
// lib/theme/theme_manager.dart
class ThemeManager extends ChangeNotifier {
  // 使用 ChangeNotifier 来管理主题状态
  // 当主题改变时，会自动通知所有监听的 Widget 重建
}
```

**核心概念:**
- `ChangeNotifier`: Flutter 的状态管理基类，当状态改变时可以通知监听者
- `notifyListeners()`: 通知所有监听者状态已改变，触发 UI 重建
- 枚举 `AppThemeMode`: 定义三种主题模式（浅色、深色、跟随系统）

### 2. Provider 状态管理
```dart
// main.dart 中的状态管理设置
ChangeNotifierProvider(
  create: (context) => ThemeManager(), // 创建主题管理器实例
  child: Consumer<ThemeManager>(      // 监听主题管理器的变化
    builder: (context, themeManager, child) {
      return MaterialApp(
        themeMode: themeManager.flutterThemeMode, // 根据管理器状态设置主题
      );
    },
  ),
)
```

**学习重点:**
- `ChangeNotifierProvider`: 在 Widget 树的顶层提供状态对象
- `Consumer`: 监听状态变化并重建 UI
- `context.read()`: 获取状态对象但不监听变化
- `context.watch()`: 获取状态对象并监听变化

## 🎛️ 主题切换组件

### 1. 完整主题选择器 (ThemeSwitcher)
```dart
ThemeSwitcher(
  themeManager: themeManager,
  showLabel: true,  // 是否显示"主题设置"标题
)
```
- 显示三个选项：浅色模式、深色模式、跟随系统
- 每个选项包含图标、标题、描述和选择状态
- 使用 `InkWell` 实现点击效果

### 2. 紧凑主题按钮 (ThemeSwitcher compact)
```dart
ThemeSwitcher(
  themeManager: themeManager,
  compact: true,  // 紧凑模式，只显示图标
)
```
- 只显示当前主题对应的图标
- 点击可在三种模式间循环切换

### 3. 应用栏主题按钮 (AppBarThemeButton)
```dart
AppBarThemeButton(themeManager: themeManager)
```
- 专门用于应用栏的主题切换按钮
- 点击后弹出主题选择对话框

### 4. 浮动主题按钮 (FloatingThemeButton)
```dart
FloatingThemeButton(themeManager: themeManager)
```
- 小型浮动操作按钮
- 适合放在页面右下角

## 🌈 主题配置详解

### 1. 颜色系统 (AppColors)
```dart
class AppColors {
  // 主色调 - 橙色系（美食主题）
  static const Color primaryOrange = Color(0xFFFF6B35);
  static const Color primaryOrangeLight = Color(0xFFFF8C5A);
  static const Color primaryOrangeDark = Color(0xFFE55A2B);
  
  // 次要颜色 - 绿色系（新鲜食材主题）
  static const Color secondaryGreen = Color(0xFF4CAF50);
  // ... 更多颜色定义
}
```

### 2. 文字样式 (AppTextStyles)
```dart
class AppTextStyles {
  static const TextStyle heading1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
    height: 1.2, // 行高
  );
  // ... 更多样式定义
}
```

### 3. 主题数据 (AppTheme)
```dart
class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,           // 使用 Material 3 设计
    brightness: Brightness.light, // 明亮模式
    colorScheme: const ColorScheme.light(...), // 颜色方案
    // ... 详细的主题配置
  );
}
```

## 🔧 使用方法

### 1. 在新页面中使用主题切换
```dart
class MyNewPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // 获取主题管理器实例
    final themeManager = context.read<ThemeManager>();
    
    return Scaffold(
      appBar: AppBar(
        title: Text('新页面'),
        actions: [
          // 添加主题切换按钮
          AppBarThemeButton(themeManager: themeManager),
        ],
      ),
      body: Column(
        children: [
          // 显示当前主题状态
          Consumer<ThemeManager>(
            builder: (context, themeManager, child) {
              return Text('当前主题: ${themeManager.getThemeModeDisplayName()}');
            },
          ),
          
          // 完整的主题切换面板
          ThemeSwitcher(themeManager: themeManager),
        ],
      ),
    );
  }
}
```

### 2. 监听主题变化
```dart
// 方法1: 使用 Consumer
Consumer<ThemeManager>(
  builder: (context, themeManager, child) {
    // 这里的代码会在主题改变时重新执行
    return Container(
      color: themeManager.isDarkMode(context) ? Colors.black : Colors.white,
      child: Text('主题: ${themeManager.getThemeModeDisplayName()}'),
    );
  },
)

// 方法2: 使用 context.watch()
Widget build(BuildContext context) {
  final themeManager = context.watch<ThemeManager>(); // 会监听变化
  return Text('当前主题: ${themeManager.getThemeModeDisplayName()}');
}
```

### 3. 程序化切换主题
```dart
// 获取主题管理器
final themeManager = context.read<ThemeManager>();

// 切换到特定主题
themeManager.setLightMode();  // 浅色
themeManager.setDarkMode();   // 深色
themeManager.setSystemMode(); // 跟随系统

// 在三种模式间循环切换
themeManager.toggleTheme();

// 设置为特定模式
themeManager.setThemeMode(AppThemeMode.dark);
```

## 🎯 最佳实践

### 1. 性能优化
```dart
// ✅ 好的做法：只在需要时监听状态变化
Consumer<ThemeManager>(
  builder: (context, themeManager, child) {
    return MyThemeAwareWidget();
  },
)

// ❌ 避免：不必要的状态监听
Widget build(BuildContext context) {
  final themeManager = context.watch<ThemeManager>(); // 整个 widget 都会重建
  return ComplexWidget(); // 如果这个 widget 不依赖主题，就不应该监听
}
```

### 2. 状态管理
```dart
// ✅ 获取实例但不监听变化（适合事件处理）
final themeManager = context.read<ThemeManager>();

// ✅ 获取实例并监听变化（适合 UI 构建）
final themeManager = context.watch<ThemeManager>();
```

### 3. 主题适配
```dart
// 根据主题调整颜色
Container(
  color: Theme.of(context).brightness == Brightness.dark 
    ? AppColors.surfaceDark 
    : AppColors.surfaceLight,
)

// 或者使用主题管理器
Consumer<ThemeManager>(
  builder: (context, themeManager, child) {
    return Container(
      color: themeManager.isDarkMode(context) 
        ? AppColors.surfaceDark 
        : AppColors.surfaceLight,
    );
  },
)
```

## 🚀 扩展功能

### 1. 添加新的主题模式
```dart
enum AppThemeMode {
  light,
  dark,
  system,
  custom, // 新增自定义主题
}
```

### 2. 持久化主题设置
```dart
// 可以集成 SharedPreferences 来保存用户的主题选择
class ThemeManager extends ChangeNotifier {
  void setThemeMode(AppThemeMode mode) {
    _themeMode = mode;
    _saveThemePreference(mode); // 保存到本地存储
    notifyListeners();
  }
}
```

### 3. 主题动画
```dart
// 可以添加主题切换时的过渡动画
AnimatedTheme(
  data: currentTheme,
  duration: Duration(milliseconds: 300),
  child: MyApp(),
)
```

这个主题系统的设计遵循了 Flutter 的最佳实践，使用 Provider 进行状态管理，支持明暗主题切换，并提供了多种使用方式。你可以根据需要扩展和自定义这个系统。