import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_spacing.dart';
import '../../theme/theme_manager.dart';
import '../../widgets/styled_button.dart';
import '../../routes/app_routes.dart';

/// 欢迎页面 - 应用启动时的引导页面
/// 展示应用介绍和核心功能，引导用户进入偏好设置
class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    // 初始化动画控制器
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // 淡入动画
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeInOut),
    ));

    // 滑动动画
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.3, 1.0, curve: Curves.easeOutCubic),
    ));

    // 启动动画
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeManager = context.read<ThemeManager>();
    
    return Scaffold(
      // 使用渐变背景
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primaryOrange.withValues(alpha: 0.8),
              AppColors.primaryOrangeLight.withValues(alpha: 0.6),
              AppColors.secondaryGreen.withValues(alpha: 0.3),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              children: [
                // 顶部主题切换按钮
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    onPressed: () => themeManager.toggleTheme(),
                    icon: Icon(
                      themeManager.getThemeModeIcon(),
                      color: AppColors.textLight,
                    ),
                    tooltip: '切换主题',
                  ),
                ),
                
                // 主要内容区域
                Expanded(
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // 应用Logo和名称
                          _buildLogo(),
                          
                          const SizedBox(height: AppSpacing.xxl),
                          
                          // 标语
                          Text(
                            '发现美味，分享快乐',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: AppColors.textLight,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          
                          const SizedBox(height: AppSpacing.lg),
                          
                          // 描述文本
                          Text(
                            '汇集全球美食食谱，让烹饪变得简单有趣。\n个性化推荐，智能搜索，记录你的美食之旅。',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppColors.textLight.withValues(alpha: 0.9),
                              height: 1.6,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          
                          const SizedBox(height: AppSpacing.xxl),
                          
                          // 特色功能展示
                          _buildFeatureList(),
                        ],
                      ),
                    ),
                  ),
                ),
                
                // 底部按钮
                SlideTransition(
                  position: _slideAnimation,
                  child: Column(
                    children: [
                      // 开始使用按钮
                      StyledButton(
                        text: '开始美食之旅',
                        onPressed: () => AppRoutes.toPreferencesSetup(context),
                        type: StyledButtonType.primary,
                        fullWidth: true,
                      ),
                      
                      const SizedBox(height: AppSpacing.md),
                      
                      // 跳过设置按钮
                      StyledButton(
                        text: '稍后设置',
                        onPressed: () => AppRoutes.toMainNavigation(context),
                        type: StyledButtonType.text,
                        fullWidth: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 构建应用Logo
  Widget _buildLogo() {
    return Column(
      children: [
        // Logo图标容器
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: AppColors.textLight,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Icon(
            Icons.restaurant_menu,
            size: 60,
            color: AppColors.primaryOrange,
          ),
        ),
        
        const SizedBox(height: AppSpacing.lg),
        
        // 应用名称
        Text(
          'CookPedia',
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
            color: AppColors.textLight,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }

  /// 构建特色功能列表
  Widget _buildFeatureList() {
    final features = [
      {
        'icon': Icons.auto_awesome,
        'title': '智能推荐',
        'description': '基于你的口味偏好',
      },
      {
        'icon': Icons.search,
        'title': '智能搜索',
        'description': '快速找到想要的食谱',
      },
      {
        'icon': Icons.favorite,
        'title': '收藏管理',
        'description': '保存你喜欢的食谱',
      },
    ];

    return Column(
      children: features.map((feature) => 
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Row(
            children: [
              // 图标
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.textLight.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: Icon(
                  feature['icon'] as IconData,
                  color: AppColors.textLight,
                  size: AppSpacing.iconSm,
                ),
              ),
              
              const SizedBox(width: AppSpacing.md),
              
              // 文本内容
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      feature['title'] as String,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.textLight,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      feature['description'] as String,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textLight.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ).toList(),
    );
  }
}