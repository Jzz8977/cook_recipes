import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/styled_button.dart';
import '../../widgets/styled_card.dart';
import '../../routes/app_routes.dart';
import '../../models/user.dart';

/// 用户偏好设置页面
/// 用于收集用户的饮食偏好、技能水平等信息，用于个性化推荐
class PreferencesSetupPage extends StatefulWidget {
  const PreferencesSetupPage({super.key});

  @override
  State<PreferencesSetupPage> createState() => _PreferencesSetupPageState();
}

class _PreferencesSetupPageState extends State<PreferencesSetupPage> {
  final PageController _pageController = PageController();
  int _currentStep = 0;
  final int _totalSteps = 4;

  // 用户偏好设置数据
  final Set<String> _selectedDietaryRestrictions = {};
  final Set<String> _selectedAllergies = {};
  final Set<String> _selectedFavoriteCategories = {};
  String _selectedSkillLevel = '初学者';
  int _selectedMaxCookTime = 60;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  /// 前进到下一步
  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      setState(() {
        _currentStep++;
      });
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  /// 返回上一步
  void _previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  /// 完成设置
  void _completeSetup() {
    // 创建用户偏好对象
    final preferences = UserPreferences(
      dietaryRestrictions: _selectedDietaryRestrictions.toList(),
      allergies: _selectedAllergies.toList(),
      favoriteCategories: _selectedFavoriteCategories.toList(),
      skillLevel: _selectedSkillLevel,
      maxCookTime: _selectedMaxCookTime,
    );

    // TODO: 保存用户偏好到本地存储或服务器
    print('用户偏好设置完成: ${preferences.toJson()}');

    // 导航到主页面
    AppRoutes.toMainNavigation(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('个性化设置'),
        leading: _currentStep > 0
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: _previousStep,
              )
            : null,
      ),
      body: Column(
        children: [
          // 进度指示器
          _buildProgressIndicator(),
          
          // 页面内容
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(), // 禁止手势滑动
              children: [
                _buildDietaryRestrictionsStep(),
                _buildAllergiesStep(),
                _buildFavoriteCategoriesStep(),
                _buildSkillAndTimeStep(),
              ],
            ),
          ),
          
          // 底部按钮
          _buildBottomButtons(),
        ],
      ),
    );
  }

  /// 构建进度指示器
  Widget _buildProgressIndicator() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: List.generate(_totalSteps, (index) {
          final isActive = index <= _currentStep;
          final isCompleted = index < _currentStep;
          
          return Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(
                right: index < _totalSteps - 1 ? AppSpacing.sm : 0,
              ),
              decoration: BoxDecoration(
                color: isActive
                    ? AppColors.primaryOrange
                    : AppColors.divider,
                borderRadius: BorderRadius.circular(2),
              ),
              child: isCompleted
                  ? const Icon(
                      Icons.check,
                      size: 12,
                      color: AppColors.textLight,
                    )
                  : null,
            ),
          );
        }),
      ),
    );
  }

  /// 构建饮食限制选择步骤
  Widget _buildDietaryRestrictionsStep() {
    final options = [
      {'id': '素食', 'title': '素食', 'icon': Icons.eco},
      {'id': '纯素食', 'title': '纯素食', 'icon': Icons.grass},
      {'id': '无麸质', 'title': '无麸质', 'icon': Icons.no_meals},
      {'id': '无糖', 'title': '无糖', 'icon': Icons.block},
      {'id': '低脂', 'title': '低脂', 'icon': Icons.fitness_center},
      {'id': '低卡', 'title': '低卡', 'icon': Icons.speed},
      {'id': '无乳糖', 'title': '无乳糖', 'icon': Icons.local_drink},
      {'id': '低钠', 'title': '低钠', 'icon': Icons.water_drop},
    ];

    return _buildStepContent(
      title: '选择你的饮食偏好',
      subtitle: '帮助我们为你推荐合适的食谱',
      child: _buildSelectionGrid(
        options: options,
        selectedItems: _selectedDietaryRestrictions,
        onSelectionChanged: (item, isSelected) {
          setState(() {
            if (isSelected) {
              _selectedDietaryRestrictions.add(item);
            } else {
              _selectedDietaryRestrictions.remove(item);
            }
          });
        },
      ),
    );
  }

  /// 构建过敏原选择步骤
  Widget _buildAllergiesStep() {
    final options = [
      {'id': '坚果', 'title': '坚果类', 'icon': Icons.emoji_nature},
      {'id': '海鲜', 'title': '海鲜类', 'icon': Icons.set_meal},
      {'id': '鸡蛋', 'title': '鸡蛋', 'icon': Icons.egg},
      {'id': '牛奶', 'title': '乳制品', 'icon': Icons.local_cafe},
      {'id': '小麦', 'title': '小麦', 'icon': Icons.grass},
      {'id': '大豆', 'title': '豆类', 'icon': Icons.circle},
      {'id': '芝麻', 'title': '芝麻', 'icon': Icons.grain},
      {'id': '花生', 'title': '花生', 'icon': Icons.emoji_food_beverage},
    ];

    return _buildStepContent(
      title: '告诉我们你的过敏信息',
      subtitle: '我们会为你过滤包含这些食材的食谱',
      child: _buildSelectionGrid(
        options: options,
        selectedItems: _selectedAllergies,
        onSelectionChanged: (item, isSelected) {
          setState(() {
            if (isSelected) {
              _selectedAllergies.add(item);
            } else {
              _selectedAllergies.remove(item);
            }
          });
        },
      ),
    );
  }

  /// 构建喜欢的食谱分类步骤
  Widget _buildFavoriteCategoriesStep() {
    final options = [
      {'id': '中式菜', 'title': '中式菜', 'icon': Icons.ramen_dining},
      {'id': '西式菜', 'title': '西式菜', 'icon': Icons.local_pizza},
      {'id': '日式菜', 'title': '日式菜', 'icon': Icons.rice_bowl},
      {'id': '韩式菜', 'title': '韩式菜', 'icon': Icons.restaurant},
      {'id': '甜点', 'title': '甜点', 'icon': Icons.cake},
      {'id': '汤品', 'title': '汤品', 'icon': Icons.soup_kitchen},
      {'id': '沙拉', 'title': '沙拉', 'icon': Icons.local_florist},
      {'id': '烘焙', 'title': '烘焙', 'icon': Icons.bakery_dining},
    ];

    return _buildStepContent(
      title: '选择你喜欢的料理类型',
      subtitle: '我们会优先推荐这些类型的食谱',
      child: _buildSelectionGrid(
        options: options,
        selectedItems: _selectedFavoriteCategories,
        onSelectionChanged: (item, isSelected) {
          setState(() {
            if (isSelected) {
              _selectedFavoriteCategories.add(item);
            } else {
              _selectedFavoriteCategories.remove(item);
            }
          });
        },
      ),
    );
  }

  /// 构建技能水平和时间偏好步骤
  Widget _buildSkillAndTimeStep() {
    return _buildStepContent(
      title: '最后一步！',
      subtitle: '告诉我们你的烹饪技能和时间偏好',
      child: Column(
        children: [
          // 技能水平选择
          StyledCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '你的烹饪技能水平？',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                ...['初学者', '中级', '高级'].map((level) {
                  return RadioListTile<String>(
                    title: Text(level),
                    value: level,
                    groupValue: _selectedSkillLevel,
                    onChanged: (value) {
                      setState(() {
                        _selectedSkillLevel = value!;
                      });
                    },
                    activeColor: AppColors.primaryOrange,
                  );
                }),
              ],
            ),
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // 最大烹饪时间选择
          StyledCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '你通常有多少时间烹饪？',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  '最多 ${_selectedMaxCookTime} 分钟',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.primaryOrange,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Slider(
                  value: _selectedMaxCookTime.toDouble(),
                  min: 15,
                  max: 180,
                  divisions: 11,
                  label: '$_selectedMaxCookTime 分钟',
                  onChanged: (value) {
                    setState(() {
                      _selectedMaxCookTime = value.round();
                    });
                  },
                  activeColor: AppColors.primaryOrange,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 构建步骤内容的通用布局
  Widget _buildStepContent({
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Expanded(child: child),
        ],
      ),
    );
  }

  /// 构建选择网格
  Widget _buildSelectionGrid({
    required List<Map<String, dynamic>> options,
    required Set<String> selectedItems,
    required Function(String, bool) onSelectionChanged,
  }) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppSpacing.md,
        mainAxisSpacing: AppSpacing.md,
        childAspectRatio: 2.5,
      ),
      itemCount: options.length,
      itemBuilder: (context, index) {
        final option = options[index];
        final id = option['id'] as String;
        final title = option['title'] as String;
        final icon = option['icon'] as IconData;
        final isSelected = selectedItems.contains(id);

        return InkWell(
          onTap: () => onSelectionChanged(id, !isSelected),
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          child: Container(
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primaryOrange.withValues(alpha: 0.1)
                  : Colors.transparent,
              border: Border.all(
                color: isSelected
                    ? AppColors.primaryOrange
                    : AppColors.divider,
                width: isSelected ? 2 : 1,
              ),
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: Row(
              children: [
                const SizedBox(width: AppSpacing.md),
                Icon(
                  icon,
                  color: isSelected
                      ? AppColors.primaryOrange
                      : AppColors.textSecondary,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isSelected
                          ? AppColors.primaryOrange
                          : AppColors.textPrimary,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ),
                if (isSelected)
                  const Padding(
                    padding: EdgeInsets.only(right: AppSpacing.sm),
                    child: Icon(
                      Icons.check_circle,
                      color: AppColors.primaryOrange,
                      size: AppSpacing.iconSm,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// 构建底部按钮
  Widget _buildBottomButtons() {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        children: [
          // 跳过按钮
          if (_currentStep < _totalSteps - 1)
            Expanded(
              child: StyledButton(
                text: '跳过',
                onPressed: () => AppRoutes.toMainNavigation(context),
                type: StyledButtonType.text,
              ),
            ),
          
          if (_currentStep < _totalSteps - 1) const SizedBox(width: AppSpacing.md),
          
          // 下一步/完成按钮
          Expanded(
            flex: _currentStep == _totalSteps - 1 ? 1 : 2,
            child: StyledButton(
              text: _currentStep == _totalSteps - 1 ? '完成设置' : '下一步',
              onPressed: _currentStep == _totalSteps - 1 ? _completeSetup : _nextStep,
              type: StyledButtonType.primary,
            ),
          ),
        ],
      ),
    );
  }
}