import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Provider 状态管理库
import 'theme/app_theme.dart';
import 'theme/theme_manager.dart'; // 主题管理器
import 'routes/app_routes.dart'; // 路由管理

void main() {
  // 应用程序的入口点
  // 这里创建了一个 MyApp 实例并运行应用
  runApp(const MyApp());
}

/// 应用程序的根组件
/// 这是整个应用的最顶层 Widget，负责设置全局配置
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 使用 ChangeNotifierProvider 包装整个应用
    // 这样可以让应用中的所有组件都能访问到 ThemeManager 实例
    return ChangeNotifierProvider(
      // 创建 ThemeManager 实例
      // create 方法在第一次访问时创建实例，并在应用生命周期中保持唯一
      create: (context) => ThemeManager(),
      
      // Consumer 用于监听 ThemeManager 的变化
      // 当 ThemeManager 中的状态发生变化时，Consumer 会自动重建其子组件
      child: Consumer<ThemeManager>(
        builder: (context, themeManager, child) {
          return MaterialApp(
            title: '我要做的 AI',
            
            // 使用自定义的浅色主题
            theme: AppTheme.lightTheme,
            
            // 使用自定义的深色主题  
            darkTheme: AppTheme.darkTheme,
            
            // 主题模式由 ThemeManager 控制
            // 这样用户的主题选择会实时反映到整个应用中
            themeMode: themeManager.flutterThemeMode,
            
            // 去除右上角的 debug 标签
            debugShowCheckedModeBanner: false,
            
            // 配置应用路由
            routes: AppRoutes.routes,
            onGenerateRoute: AppRoutes.onGenerateRoute,
            initialRoute: AppRoutes.welcome,
          );
        },
      ),
    );
  }
}

