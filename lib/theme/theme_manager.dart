import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// 主题模式枚举
/// 定义应用支持的三种主题模式
enum AppThemeMode {
  light,  // 浅色模式
  dark,   // 深色模式
  system, // 跟随系统设置
}

/// 主题管理器类
/// 使用 ChangeNotifier 来管理全局主题状态
/// 这样可以让所有监听的 Widget 在主题改变时自动重建
class ThemeManager extends ChangeNotifier {
  // 私有变量，存储当前主题模式
  AppThemeMode _themeMode = AppThemeMode.system;

  /// 获取当前主题模式的公开方法
  /// getter 方法，外部可以通过 themeManager.themeMode 访问
  AppThemeMode get themeMode => _themeMode;

  /// 获取当前是否为深色模式
  /// 这个方法会根据当前设置和系统设置来判断实际显示的主题
  bool isDarkMode(BuildContext context) {
    switch (_themeMode) {
      case AppThemeMode.light:
        return false; // 浅色模式，返回 false
      case AppThemeMode.dark:
        return true;  // 深色模式，返回 true
      case AppThemeMode.system:
        // 跟随系统模式，需要获取系统当前的亮度设置
        // MediaQuery.platformBrightnessOf() 可以获取系统亮度
        return MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    }
  }

  /// 获取 Flutter ThemeMode 枚举值
  /// 将我们自定义的 AppThemeMode 转换为 Flutter 原生的 ThemeMode
  /// 这是为了适配 MaterialApp 的 themeMode 属性
  ThemeMode get flutterThemeMode {
    switch (_themeMode) {
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
        return ThemeMode.dark;
      case AppThemeMode.system:
        return ThemeMode.system;
    }
  }

  /// 设置主题模式
  /// 当用户切换主题时调用此方法
  void setThemeMode(AppThemeMode mode) {
    // 如果新模式与当前模式相同，就不需要更新
    if (_themeMode == mode) return;

    // 更新主题模式
    _themeMode = mode;

    // 调用 notifyListeners() 通知所有监听者状态已改变
    // 这会触发所有使用了 Consumer<ThemeManager> 或 context.watch<ThemeManager>() 的 Widget 重建
    notifyListeners();

    // 根据新的主题模式更新系统状态栏样式
    _updateSystemChrome();
  }

  /// 切换到浅色模式
  void setLightMode() => setThemeMode(AppThemeMode.light);

  /// 切换到深色模式  
  void setDarkMode() => setThemeMode(AppThemeMode.dark);

  /// 切换到系统模式
  void setSystemMode() => setThemeMode(AppThemeMode.system);

  /// 在三种模式之间循环切换
  /// 这个方法可以用于实现一键切换功能
  void toggleTheme() {
    switch (_themeMode) {
      case AppThemeMode.light:
        setThemeMode(AppThemeMode.dark);   // 浅色 -> 深色
        break;
      case AppThemeMode.dark:
        setThemeMode(AppThemeMode.system); // 深色 -> 系统
        break;
      case AppThemeMode.system:
        setThemeMode(AppThemeMode.light);  // 系统 -> 浅色
        break;
    }
  }

  /// 更新系统状态栏和导航栏的样式
  /// 根据当前主题调整状态栏文字和图标的颜色
  void _updateSystemChrome() {
    // SystemChrome 用于控制系统UI的外观
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        // 状态栏背景色（通常设为透明）
        statusBarColor: Colors.transparent,
        
        // 状态栏图标亮度（深色模式下用浅色图标，浅色模式下用深色图标）
        statusBarIconBrightness: _themeMode == AppThemeMode.dark 
            ? Brightness.light 
            : Brightness.dark,
            
        // 状态栏文字亮度
        statusBarBrightness: _themeMode == AppThemeMode.dark 
            ? Brightness.dark 
            : Brightness.light,
            
        // 导航栏背景色
        systemNavigationBarColor: _themeMode == AppThemeMode.dark 
            ? const Color(0xFF121212)  // 深色模式使用深色背景
            : Colors.white,            // 浅色模式使用白色背景
            
        // 导航栏图标亮度
        systemNavigationBarIconBrightness: _themeMode == AppThemeMode.dark 
            ? Brightness.light 
            : Brightness.dark,
      ),
    );
  }

  /// 获取主题模式的显示名称
  /// 用于在UI中显示当前主题的名称
  String getThemeModeDisplayName() {
    switch (_themeMode) {
      case AppThemeMode.light:
        return '浅色模式';
      case AppThemeMode.dark:
        return '深色模式';
      case AppThemeMode.system:
        return '跟随系统';
    }
  }

  /// 获取主题模式对应的图标
  /// 用于在UI中显示对应的图标
  IconData getThemeModeIcon() {
    switch (_themeMode) {
      case AppThemeMode.light:
        return Icons.light_mode;     // 太阳图标
      case AppThemeMode.dark:
        return Icons.dark_mode;      // 月亮图标
      case AppThemeMode.system:
        return Icons.brightness_auto; // 自动亮度图标
    }
  }
}