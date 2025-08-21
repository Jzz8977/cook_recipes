import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

/// 食谱列表页面
class RecipeListPage extends StatelessWidget {
  final String? category;
  final String? title;
  
  const RecipeListPage({super.key, this.category, this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title ?? '食谱列表'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.list_alt,
              size: 64,
              color: AppColors.textSecondary,
            ),
            const SizedBox(height: 16),
            Text(
              '食谱列表页面开发中${category != null ? '\n分类: $category' : ''}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}