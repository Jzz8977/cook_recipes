import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/styled_card.dart';

/// 首页 - 应用的主页面
/// 展示食谱分类、推荐内容、热门食谱等
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CookPedia'),
        actions: [
          IconButton(
            onPressed: () {
              // TODO: 实现通知功能
            },
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 欢迎区域
            WelcomeSection(),
            SizedBox(height: AppSpacing.lg),
            
            // 快速分类
            QuickCategoriesSection(),
            SizedBox(height: AppSpacing.lg),
            
            // 推荐食谱
            RecommendedRecipesSection(),
          ],
        ),
      ),
    );
  }
}

/// 欢迎区域组件
class WelcomeSection extends StatelessWidget {
  const WelcomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return StyledCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '你好，美食家！',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            '今天想做什么好吃的？',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

/// 快速分类区域
class QuickCategoriesSection extends StatelessWidget {
  const QuickCategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'name': '早餐', 'icon': Icons.free_breakfast, 'color': AppColors.primaryOrange},
      {'name': '午餐', 'icon': Icons.lunch_dining, 'color': AppColors.secondaryGreen},
      {'name': '晚餐', 'icon': Icons.dinner_dining, 'color': AppColors.accentRed},
      {'name': '甜点', 'icon': Icons.cake, 'color': AppColors.accentYellow},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '快速分类',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: categories.map((category) {
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                child: _buildCategoryItem(
                  context,
                  name: category['name'] as String,
                  icon: category['icon'] as IconData,
                  color: category['color'] as Color,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildCategoryItem(
    BuildContext context, {
    required String name,
    required IconData icon,
    required Color color,
  }) {
    return InkWell(
      onTap: () {
        // TODO: 导航到分类页面
      },
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: AppSpacing.iconLg),
            const SizedBox(height: AppSpacing.sm),
            Text(
              name,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 推荐食谱区域
class RecommendedRecipesSection extends StatelessWidget {
  const RecommendedRecipesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '为你推荐',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () {
                // TODO: 查看更多
              },
              child: const Text('查看更多'),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        // 这里将显示推荐食谱列表
        const RecipeCard(
          title: '香煎三文鱼',
          description: '嫩滑的三文鱼配上香草调料，简单易做的健康美食',
          cookTime: '25分钟',
          difficulty: '简单',
        ),
        const SizedBox(height: AppSpacing.md),
        const RecipeCard(
          title: '经典意大利面',
          description: '传统番茄肉酱意面，浓郁的口感让人回味无穷',
          cookTime: '30分钟',
          difficulty: '中等',
        ),
      ],
    );
  }
}