import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/app_spacing.dart';
import '../theme/theme_manager.dart';

/// 主题切换开关组件
/// 这是一个无状态组件，它会监听 ThemeManager 的变化并根据变化重建UI
class ThemeSwitcher extends StatelessWidget {
  /// ThemeManager 实例，用于获取和设置主题状态
  final ThemeManager themeManager;
  
  /// 是否显示文字标签，默认为 true
  final bool showLabel;
  
  /// 是否使用紧凑模式（只显示图标），默认为 false
  final bool compact;

  const ThemeSwitcher({
    super.key,
    required this.themeManager,
    this.showLabel = true,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    // 如果是紧凑模式，只显示一个图标按钮
    if (compact) {
      return _buildCompactSwitcher(context);
    }
    
    // 否则显示完整的切换器（包含所有三个选项）
    return _buildFullSwitcher(context);
  }

  /// 构建紧凑模式的主题切换器
  /// 只显示一个图标按钮，点击可以在三种模式之间循环切换
  Widget _buildCompactSwitcher(BuildContext context) {
    return IconButton(
      // 使用当前主题模式对应的图标
      icon: Icon(themeManager.getThemeModeIcon()),
      // 设置图标颜色为主题色
      color: AppColors.primaryOrange,
      // 点击时在三种模式之间循环切换
      onPressed: () => themeManager.toggleTheme(),
      // 添加工具提示，显示当前主题模式
      tooltip: '当前: ${themeManager.getThemeModeDisplayName()}',
    );
  }

  /// 构建完整的主题切换器
  /// 显示三个选项供用户选择
  Widget _buildFullSwitcher(BuildContext context) {
    return Card(
      // 使用主题中定义的卡片样式
      elevation: AppSpacing.cardElevation,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          // 设置列的大小为包裹内容
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 如果需要显示标签，则显示"主题设置"标题
            if (showLabel) ...[
              Row(
                children: [
                  Icon(
                    Icons.palette,
                    color: AppColors.primaryOrange,
                    size: AppSpacing.iconSm,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    '主题设置',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryOrange,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            
            // 浅色模式选项
            _buildThemeOption(
              context,
              mode: AppThemeMode.light,
              icon: Icons.light_mode,
              title: '浅色模式',
              subtitle: '始终使用浅色主题',
            ),
            
            // 深色模式选项
            _buildThemeOption(
              context,
              mode: AppThemeMode.dark,
              icon: Icons.dark_mode,
              title: '深色模式',
              subtitle: '始终使用深色主题',
            ),
            
            // 跟随系统选项
            _buildThemeOption(
              context,
              mode: AppThemeMode.system,
              icon: Icons.brightness_auto,
              title: '跟随系统',
              subtitle: '根据系统设置自动切换',
            ),
          ],
        ),
      ),
    );
  }

  /// 构建单个主题选项
  /// 每个选项包含图标、标题、副标题和单选按钮
  Widget _buildThemeOption(
    BuildContext context, {
    required AppThemeMode mode,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    // 判断当前选项是否被选中
    final isSelected = themeManager.themeMode == mode;
    
    return InkWell(
      // 点击时设置对应的主题模式
      onTap: () => themeManager.setThemeMode(mode),
      // 设置点击区域的圆角
      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.sm,
          horizontal: AppSpacing.xs,
        ),
        child: Row(
          children: [
            // 主题图标
            Container(
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                // 如果被选中，使用主题色背景；否则使用透明背景
                color: isSelected 
                    ? AppColors.primaryOrange.withValues(alpha: 0.1)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              ),
              child: Icon(
                icon,
                // 如果被选中，使用主题色；否则使用次要文字色
                color: isSelected 
                    ? AppColors.primaryOrange 
                    : AppColors.textSecondary,
                size: AppSpacing.iconSm,
              ),
            ),
            
            const SizedBox(width: AppSpacing.md),
            
            // 标题和副标题
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      color: isSelected 
                          ? AppColors.primaryOrange 
                          : null, // 使用默认颜色
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            
            // 单选按钮 - 使用新的方式避免弃用警告
            Transform.scale(
              scale: 0.8,
              child: Checkbox(
                value: isSelected,
                onChanged: (bool? value) {
                  if (value == true) {
                    themeManager.setThemeMode(mode);
                  }
                },
                activeColor: AppColors.primaryOrange,
                shape: const CircleBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 浮动主题切换按钮
/// 一个简单的浮动按钮，可以在任何页面上使用
class FloatingThemeButton extends StatelessWidget {
  final ThemeManager themeManager;

  const FloatingThemeButton({
    super.key,
    required this.themeManager,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.small(
      // 使用当前主题模式对应的图标
      onPressed: () => themeManager.toggleTheme(),
      tooltip: '切换主题: ${themeManager.getThemeModeDisplayName()}',
      backgroundColor: AppColors.primaryOrange,
      foregroundColor: AppColors.textLight,
      child: Icon(themeManager.getThemeModeIcon()),
    );
  }
}

/// 应用栏主题切换按钮
/// 专门用于应用栏中的主题切换图标按钮
class AppBarThemeButton extends StatelessWidget {
  final ThemeManager themeManager;

  const AppBarThemeButton({
    super.key,
    required this.themeManager,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(themeManager.getThemeModeIcon()),
      onPressed: () => _showThemeDialog(context),
      tooltip: '主题设置',
    );
  }

  /// 显示主题选择对话框
  /// 当用户点击应用栏的主题按钮时，会弹出这个对话框
  void _showThemeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(
                Icons.palette,
                color: AppColors.primaryOrange,
              ),
              const SizedBox(width: AppSpacing.sm),
              const Text('选择主题'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 浅色模式选项
              _buildDialogOption(
                context,
                mode: AppThemeMode.light,
                icon: Icons.light_mode,
                title: '浅色模式',
              ),
              
              // 深色模式选项
              _buildDialogOption(
                context,
                mode: AppThemeMode.dark,
                icon: Icons.dark_mode,
                title: '深色模式',
              ),
              
              // 跟随系统选项
              _buildDialogOption(
                context,
                mode: AppThemeMode.system,
                icon: Icons.brightness_auto,
                title: '跟随系统',
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('关闭'),
            ),
          ],
        );
      },
    );
  }

  /// 构建对话框中的主题选项
  Widget _buildDialogOption(
    BuildContext context, {
    required AppThemeMode mode,
    required IconData icon,
    required String title,
  }) {
    final isSelected = themeManager.themeMode == mode;
    
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? AppColors.primaryOrange : AppColors.textSecondary,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? AppColors.primaryOrange : null,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      trailing: isSelected 
          ? Icon(Icons.check, color: AppColors.primaryOrange) 
          : null,
      onTap: () {
        themeManager.setThemeMode(mode);
        Navigator.of(context).pop();
      },
    );
  }
}