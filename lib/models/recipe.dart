/// 食谱数据模型
/// 定义食谱的基本数据结构，包含食谱的所有基本信息
class Recipe {
  final String id;              // 食谱唯一标识
  final String title;           // 食谱标题
  final String description;     // 食谱描述
  final String imageUrl;        // 食谱图片URL
  final int cookTime;           // 烹饪时间（分钟）
  final int servings;           // 份数
  final String difficulty;      // 难度等级（简单、中等、困难）
  final double rating;          // 评分（1-5星）
  final int reviewCount;        // 评价数量
  final List<String> tags;      // 标签（如：素食、无糖等）
  final List<String> categories; // 分类（如：早餐、午餐、晚餐等）
  final String authorId;        // 作者ID
  final String authorName;      // 作者名称
  final String authorAvatar;    // 作者头像
  final DateTime createdAt;     // 创建时间
  final bool isFavorite;        // 是否收藏
  final List<Ingredient> ingredients; // 食材列表
  final List<CookingStep> steps;      // 烹饪步骤

  const Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.cookTime,
    required this.servings,
    required this.difficulty,
    required this.rating,
    required this.reviewCount,
    required this.tags,
    required this.categories,
    required this.authorId,
    required this.authorName,
    required this.authorAvatar,
    required this.createdAt,
    this.isFavorite = false,
    this.ingredients = const [],
    this.steps = const [],
  });

  /// 从 JSON 创建 Recipe 对象
  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      cookTime: json['cookTime'] as int,
      servings: json['servings'] as int,
      difficulty: json['difficulty'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'] as int,
      tags: List<String>.from(json['tags'] as List),
      categories: List<String>.from(json['categories'] as List),
      authorId: json['authorId'] as String,
      authorName: json['authorName'] as String,
      authorAvatar: json['authorAvatar'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      isFavorite: json['isFavorite'] as bool? ?? false,
      ingredients: (json['ingredients'] as List?)
          ?.map((item) => Ingredient.fromJson(item))
          .toList() ?? [],
      steps: (json['steps'] as List?)
          ?.map((item) => CookingStep.fromJson(item))
          .toList() ?? [],
    );
  }

  /// 转换为 JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'cookTime': cookTime,
      'servings': servings,
      'difficulty': difficulty,
      'rating': rating,
      'reviewCount': reviewCount,
      'tags': tags,
      'categories': categories,
      'authorId': authorId,
      'authorName': authorName,
      'authorAvatar': authorAvatar,
      'createdAt': createdAt.toIso8601String(),
      'isFavorite': isFavorite,
      'ingredients': ingredients.map((item) => item.toJson()).toList(),
      'steps': steps.map((item) => item.toJson()).toList(),
    };
  }

  /// 复制并修改部分属性
  Recipe copyWith({
    String? id,
    String? title,
    String? description,
    String? imageUrl,
    int? cookTime,
    int? servings,
    String? difficulty,
    double? rating,
    int? reviewCount,
    List<String>? tags,
    List<String>? categories,
    String? authorId,
    String? authorName,
    String? authorAvatar,
    DateTime? createdAt,
    bool? isFavorite,
    List<Ingredient>? ingredients,
    List<CookingStep>? steps,
  }) {
    return Recipe(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      cookTime: cookTime ?? this.cookTime,
      servings: servings ?? this.servings,
      difficulty: difficulty ?? this.difficulty,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      tags: tags ?? this.tags,
      categories: categories ?? this.categories,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      authorAvatar: authorAvatar ?? this.authorAvatar,
      createdAt: createdAt ?? this.createdAt,
      isFavorite: isFavorite ?? this.isFavorite,
      ingredients: ingredients ?? this.ingredients,
      steps: steps ?? this.steps,
    );
  }

  /// 获取格式化的烹饪时间
  String get formattedCookTime {
    if (cookTime < 60) {
      return '${cookTime}分钟';
    } else {
      final hours = cookTime ~/ 60;
      final minutes = cookTime % 60;
      return minutes > 0 ? '${hours}小时${minutes}分钟' : '${hours}小时';
    }
  }

  /// 获取难度等级颜色
  String get difficultyColor {
    switch (difficulty) {
      case '简单':
        return '#4CAF50'; // 绿色
      case '中等':
        return '#FF9800'; // 橙色
      case '困难':
        return '#F44336'; // 红色
      default:
        return '#757575'; // 灰色
    }
  }

  /// 判断是否为新食谱（7天内创建）
  bool get isNew {
    final now = DateTime.now();
    final difference = now.difference(createdAt).inDays;
    return difference <= 7;
  }
}

/// 食材模型
class Ingredient {
  final String name;        // 食材名称
  final String amount;      // 用量
  final String unit;        // 单位
  final String? note;       // 备注

  const Ingredient({
    required this.name,
    required this.amount,
    required this.unit,
    this.note,
  });

  factory Ingredient.fromJson(Map<String, dynamic> json) {
    return Ingredient(
      name: json['name'] as String,
      amount: json['amount'] as String,
      unit: json['unit'] as String,
      note: json['note'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'amount': amount,
      'unit': unit,
      if (note != null) 'note': note,
    };
  }

  /// 获取格式化的食材信息
  String get formattedInfo {
    final baseInfo = '$name $amount$unit';
    return note != null ? '$baseInfo（$note）' : baseInfo;
  }
}

/// 烹饪步骤模型
class CookingStep {
  final int stepNumber;     // 步骤序号
  final String instruction; // 指令说明
  final String? imageUrl;   // 步骤图片（可选）
  final int? duration;      // 该步骤用时（分钟，可选）
  final String? tip;        // 小贴士

  const CookingStep({
    required this.stepNumber,
    required this.instruction,
    this.imageUrl,
    this.duration,
    this.tip,
  });

  factory CookingStep.fromJson(Map<String, dynamic> json) {
    return CookingStep(
      stepNumber: json['stepNumber'] as int,
      instruction: json['instruction'] as String,
      imageUrl: json['imageUrl'] as String?,
      duration: json['duration'] as int?,
      tip: json['tip'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'stepNumber': stepNumber,
      'instruction': instruction,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (duration != null) 'duration': duration,
      if (tip != null) 'tip': tip,
    };
  }

  /// 获取格式化的步骤时间
  String? get formattedDuration {
    return duration != null ? '约${duration}分钟' : null;
  }
}

/// 食谱分类模型
class RecipeCategory {
  final String id;
  final String name;
  final String icon;
  final String color;
  final int recipeCount;

  const RecipeCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.recipeCount,
  });

  factory RecipeCategory.fromJson(Map<String, dynamic> json) {
    return RecipeCategory(
      id: json['id'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String,
      color: json['color'] as String,
      recipeCount: json['recipeCount'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'color': color,
      'recipeCount': recipeCount,
    };
  }
}