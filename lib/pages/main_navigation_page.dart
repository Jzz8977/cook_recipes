import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/app_spacing.dart';

// 导入各个主页面（这些页面稍后创建）
import 'home/home_page.dart';
import 'search/search_page.dart';
import 'profile/profile_page.dart';

/// 主导航页面
/// 使用底部导航栏管理主要功能页面
class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _currentIndex = 0; // 当前选中的页面索引

  /// 导航页面列表
  /// 包含所有可以通过底部导航栏访问的页面
  final List<Widget> _pages = const [
    HomePage(),    // 首页 - 食谱推荐和分类
    SearchPage(),  // 搜索页 - 食谱搜索和筛选
    ProfilePage(), // 个人页 - 用户信息和设置
  ];

  /// 底部导航栏项目配置
  final List<BottomNavigationBarItem> _navItems = const [
    BottomNavigationBarItem(
      icon: Icon(Icons.home_outlined),
      activeIcon: Icon(Icons.home),
      label: '首页',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.search_outlined),
      activeIcon: Icon(Icons.search),
      label: '搜索',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person_outline),
      activeIcon: Icon(Icons.person),
      label: '我的',
    ),
  ];

  /// 处理底部导航栏点击事件
  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 主体内容 - 使用 IndexedStack 保持页面状态
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      
      // 底部导航栏
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // 固定模式，所有标签都显示
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        
        // 样式配置
        selectedItemColor: AppColors.primaryOrange,
        unselectedItemColor: AppColors.textSecondary,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.normal,
          fontSize: 12,
        ),
        
        // 背景颜色根据主题自动调整
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 8,
        
        items: _navItems,
      ),
      
      // 浮动操作按钮 - 快捷功能入口
      floatingActionButton: _buildFloatingActionButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  /// 构建浮动操作按钮
  /// 提供快速添加食谱等功能
  Widget? _buildFloatingActionButton() {
    // 只在首页显示浮动按钮
    if (_currentIndex != 0) return null;
    
    return FloatingActionButton(
      onPressed: _showQuickActionsSheet,
      backgroundColor: AppColors.primaryOrange,
      foregroundColor: AppColors.textLight,
      elevation: 6,
      child: const Icon(Icons.add),
      tooltip: '快捷操作',
    );
  }

  /// 显示快捷操作底部弹窗
  void _showQuickActionsSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppSpacing.radiusLg),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 拖拽指示条
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.divider,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                
                const SizedBox(height: AppSpacing.lg),
                
                // 标题
                Text(
                  '快捷操作',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                
                const SizedBox(height: AppSpacing.lg),
                
                // 快捷操作按钮网格
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: AppSpacing.md,
                  mainAxisSpacing: AppSpacing.md,
                  childAspectRatio: 3,
                  children: [
                    _buildQuickActionItem(
                      icon: Icons.camera_alt,
                      title: '拍照识别食谱',
                      onTap: () {
                        Navigator.pop(context);
                        _showComingSoon('拍照识别食谱');
                      },
                    ),
                    _buildQuickActionItem(
                      icon: Icons.edit_note,
                      title: '创建我的食谱',
                      onTap: () {
                        Navigator.pop(context);
                        _showComingSoon('创建我的食谱');
                      },
                    ),
                    _buildQuickActionItem(
                      icon: Icons.qr_code_scanner,
                      title: '扫码分享',
                      onTap: () {
                        Navigator.pop(context);
                        _showComingSoon('扫码分享');
                      },
                    ),
                    _buildQuickActionItem(
                      icon: Icons.schedule,
                      title: '制作计划',
                      onTap: () {
                        Navigator.pop(context);
                        _showComingSoon('制作计划');
                      },
                    ),
                  ],
                ),
                
                const SizedBox(height: AppSpacing.lg),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 构建快捷操作项目
  Widget _buildQuickActionItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.primaryOrange.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: AppColors.primaryOrange.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            const SizedBox(width: AppSpacing.md),
            Icon(
              icon,
              color: AppColors.primaryOrange,
              size: AppSpacing.iconSm,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.primaryOrange,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 显示"敬请期待"提示
  void _showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(
              Icons.star,
              color: AppColors.textLight,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                '$feature 功能正在开发中，敬请期待！',
                style: const TextStyle(color: AppColors.textLight),
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.primaryOrange,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        ),
      ),
    );
  }

  /// 获取当前页面标题
  /// 用于在应用栏中显示当前页面的名称
  String get _currentPageTitle {
    switch (_currentIndex) {
      case 0:
        return '首页';
      case 1:
        return '搜索';
      case 2:
        return '我的';
      default:
        return 'CookPedia';
    }
  }

  /// 双击返回键退出应用的时间戳
  DateTime? _lastBackPressed;

  /// 处理 Android 返回键
  /// 在首页双击返回键退出应用
  Future<bool> _onWillPop() async {
    // 如果不在首页，先回到首页
    if (_currentIndex != 0) {
      setState(() {
        _currentIndex = 0;
      });
      return false;
    }

    // 在首页的话，检查双击退出逻辑
    final now = DateTime.now();
    if (_lastBackPressed == null ||
        now.difference(_lastBackPressed!) > const Duration(seconds: 2)) {
      _lastBackPressed = now;
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('再按一次返回键退出应用'),
          duration: Duration(seconds: 2),
        ),
      );
      return false;
    }

    return true; // 允许退出应用
  }
}

/// 自定义底部导航栏项目数据类
/// 用于更复杂的导航栏配置
class NavigationItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final Color? color;

  const NavigationItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.color,
  });
}