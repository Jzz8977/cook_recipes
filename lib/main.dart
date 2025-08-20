import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Provider 状态管理库
import 'theme/app_theme.dart';
import 'theme/theme_manager.dart'; // 主题管理器
import 'widgets/theme_switcher.dart'; // 主题切换组件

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
            title: 'Cook Recipes',
            
            // 使用自定义的浅色主题
            theme: AppTheme.lightTheme,
            
            // 使用自定义的深色主题  
            darkTheme: AppTheme.darkTheme,
            
            // 主题模式由 ThemeManager 控制
            // 这样用户的主题选择会实时反映到整个应用中
            themeMode: themeManager.flutterThemeMode,
            
            // 应用的主页
            home: const MyHomePage(title: 'Cook Recipes'),
            
            // 去除右上角的 debug 标签
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}

/// 应用的主页面
/// 这是一个有状态的组件，展示了如何使用主题切换功能
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // 计数器状态，用于演示应用功能
  int _counter = 0;

  /// 增加计数器的方法
  /// setState 会触发 build 方法重新执行，更新UI
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 获取 ThemeManager 实例
    // context.read() 用于获取 Provider 提供的对象，但不会监听其变化
    final themeManager = context.read<ThemeManager>();
    
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        // 在应用栏添加主题切换按钮
        // 用户可以通过点击这个按钮来切换主题
        actions: [
          AppBarThemeButton(themeManager: themeManager),
        ],
      ),
      
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 主要内容区域
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    // 欢迎文字
                    Text(
                      '欢迎来到美食食谱！',
                      style: Theme.of(context).textTheme.displaySmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 32),
                    
                    // 计数器说明
                    Text(
                      '你已经点击了按钮这么多次:',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 16),
                    
                    // 显示计数器数值
                    Text(
                      '$_counter',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        color: AppColors.primaryOrange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    const SizedBox(height: 48),
                    
                    // 主题状态显示
                    Consumer<ThemeManager>(
                      builder: (context, themeManager, child) {
                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                themeManager.getThemeModeIcon(),
                                color: AppColors.primaryOrange,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '当前主题: ${themeManager.getThemeModeDisplayName()}',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppColors.primaryOrange,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            
            // 底部的主题切换面板
            // 这里展示了完整的主题选择界面
            ThemeSwitcher(
              themeManager: themeManager,
              showLabel: true,
            ),
          ],
        ),
      ),
      
      // 右下角的浮动操作按钮组
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // 主题切换的浮动按钮
          FloatingThemeButton(themeManager: themeManager),
          const SizedBox(height: 16),
          
          // 计数器增加按钮
          FloatingActionButton(
            onPressed: _incrementCounter,
            tooltip: '增加计数',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
