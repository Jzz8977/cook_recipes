import 'package:flutter/material.dart';
import '../pages/onboarding/welcome_page.dart';
import '../pages/onboarding/preferences_setup_page.dart';
import '../pages/home/home_page.dart';
import '../pages/recipe/recipe_detail_page.dart';
import '../pages/recipe/recipe_list_page.dart';
import '../pages/search/search_page.dart';
import '../pages/profile/profile_page.dart';
import '../pages/profile/settings_page.dart';
import '../pages/main_navigation_page.dart';

/// 应用路由管理
/// 定义所有页面的路由名称和路由构建器
class AppRoutes {
  // 路由名称常量定义
  static const String welcome = '/';                    // 欢迎页（启动页）
  static const String preferencesSetup = '/preferences-setup'; // 偏好设置页
  static const String mainNavigation = '/main';        // 主导航页面
  static const String home = '/home';                   // 首页
  static const String recipeDetail = '/recipe-detail'; // 食谱详情页
  static const String recipeList = '/recipe-list';     // 食谱列表页
  static const String search = '/search';               // 搜索页
  static const String profile = '/profile';             // 个人资料页
  static const String settings = '/settings';           // 设置页

  /// 路由表配置
  /// 将路由名称映射到对应的页面构建器
  static Map<String, WidgetBuilder> get routes {
    return {
      welcome: (context) => const WelcomePage(),
      preferencesSetup: (context) => const PreferencesSetupPage(),
      mainNavigation: (context) => const MainNavigationPage(),
      home: (context) => const HomePage(),
      search: (context) => const SearchPage(),
      profile: (context) => const ProfilePage(),
      settings: (context) => const SettingsPage(),
    };
  }

  /// 生成路由的回调函数
  /// 处理动态路由和参数传递
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      // 食谱详情页 - 需要传递食谱ID参数
      case recipeDetail:
        final recipeId = settings.arguments as String?;
        if (recipeId != null) {
          return MaterialPageRoute(
            builder: (context) => RecipeDetailPage(recipeId: recipeId),
            settings: settings,
          );
        }
        return _errorRoute('食谱ID不能为空');

      // 食谱列表页 - 可选传递分类参数
      case recipeList:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (context) => RecipeListPage(
            category: args?['category'] as String?,
            title: args?['title'] as String?,
          ),
          settings: settings,
        );

      default:
        return null; // 让系统处理其他路由
    }
  }

  /// 创建错误路由
  /// 当路由参数错误时显示错误页面
  static Route<dynamic> _errorRoute(String message) {
    return MaterialPageRoute(
      builder: (context) => Scaffold(
        appBar: AppBar(
          title: const Text('错误'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red,
              ),
              const SizedBox(height: 16),
              Text(
                message,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('返回'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 导航到欢迎页
  static Future<void> toWelcome(BuildContext context) {
    return Navigator.of(context).pushNamedAndRemoveUntil(
      welcome,
      (route) => false, // 清除所有之前的路由
    );
  }

  /// 导航到偏好设置页
  static Future<void> toPreferencesSetup(BuildContext context) {
    return Navigator.of(context).pushNamed(preferencesSetup);
  }

  /// 导航到主页面
  static Future<void> toMainNavigation(BuildContext context) {
    return Navigator.of(context).pushNamedAndRemoveUntil(
      mainNavigation,
      (route) => false, // 清除所有之前的路由
    );
  }

  /// 导航到食谱详情页
  static Future<void> toRecipeDetail(BuildContext context, String recipeId) {
    return Navigator.of(context).pushNamed(
      recipeDetail,
      arguments: recipeId,
    );
  }

  /// 导航到食谱列表页
  static Future<void> toRecipeList(
    BuildContext context, {
    String? category,
    String? title,
  }) {
    return Navigator.of(context).pushNamed(
      recipeList,
      arguments: {
        if (category != null) 'category': category,
        if (title != null) 'title': title,
      },
    );
  }

  /// 导航到搜索页
  static Future<void> toSearch(BuildContext context) {
    return Navigator.of(context).pushNamed(search);
  }

  /// 导航到个人资料页
  static Future<void> toProfile(BuildContext context) {
    return Navigator.of(context).pushNamed(profile);
  }

  /// 导航到设置页
  static Future<void> toSettings(BuildContext context) {
    return Navigator.of(context).pushNamed(settings);
  }

  /// 返回上一页
  static void goBack(BuildContext context) {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  /// 返回到指定页面
  static void popUntil(BuildContext context, String routeName) {
    Navigator.of(context).popUntil(ModalRoute.withName(routeName));
  }

  /// 替换当前页面
  static Future<void> replacePage(BuildContext context, String routeName) {
    return Navigator.of(context).pushReplacementNamed(routeName);
  }

  /// 显示底部弹出页面
  static Future<T?> showBottomSheet<T>(
    BuildContext context,
    Widget child, {
    bool isScrollControlled = false,
    bool isDismissible = true,
    Color? backgroundColor,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      backgroundColor: backgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => child,
    );
  }

  /// 显示对话框
  static Future<T?> showCustomDialog<T>(
    BuildContext context,
    Widget dialog,
  ) {
    return showDialog<T>(
      context: context,
      barrierDismissible: false,
      builder: (context) => dialog,
    );
  }

  /// 显示加载对话框
  static void showLoadingDialog(BuildContext context, {String? message}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            if (message != null) ...[
              const SizedBox(height: 16),
              Text(message),
            ],
          ],
        ),
      ),
    );
  }

  /// 隐藏加载对话框
  static void hideLoadingDialog(BuildContext context) {
    Navigator.of(context).pop();
  }
}

/// 页面过渡动画类型
enum PageTransitionType {
  fade,          // 淡入淡出
  slide,         // 滑动
  slideFromBottom, // 从底部滑入
  scale,         // 缩放
}

/// 自定义页面过渡动画
class CustomPageRoute<T> extends PageRouteBuilder<T> {
  final Widget child;
  final PageTransitionType transitionType;
  final Duration duration;

  CustomPageRoute({
    required this.child,
    this.transitionType = PageTransitionType.slide,
    this.duration = const Duration(milliseconds: 300),
    RouteSettings? settings,
  }) : super(
          pageBuilder: (context, animation, secondaryAnimation) => child,
          settings: settings,
          transitionDuration: duration,
          reverseTransitionDuration: duration,
        );

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    switch (transitionType) {
      case PageTransitionType.fade:
        return FadeTransition(opacity: animation, child: child);

      case PageTransitionType.slide:
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeInOut)),
          child: child,
        );

      case PageTransitionType.slideFromBottom:
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.0, 1.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeInOut)),
          child: child,
        );

      case PageTransitionType.scale:
        return ScaleTransition(
          scale: Tween<double>(
            begin: 0.0,
            end: 1.0,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeInOut)),
          child: child,
        );
    }
  }
}