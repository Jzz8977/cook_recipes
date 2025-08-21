import 'recipe.dart';

/// 用户模型
/// 定义用户的基本信息和偏好设置
class User {
  final String id;              // 用户唯一标识
  final String name;            // 用户姓名
  final String? email;          // 邮箱（可选）
  final String? avatarUrl;      // 头像URL
  final String? bio;            // 个人简介
  final DateTime createdAt;     // 注册时间
  final UserPreferences preferences; // 用户偏好设置
  final UserStats stats;        // 用户统计数据

  const User({
    required this.id,
    required this.name,
    this.email,
    this.avatarUrl,
    this.bio,
    required this.createdAt,
    required this.preferences,
    required this.stats,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      bio: json['bio'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      preferences: UserPreferences.fromJson(json['preferences'] as Map<String, dynamic>),
      stats: UserStats.fromJson(json['stats'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      if (email != null) 'email': email,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      if (bio != null) 'bio': bio,
      'createdAt': createdAt.toIso8601String(),
      'preferences': preferences.toJson(),
      'stats': stats.toJson(),
    };
  }

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    String? bio,
    DateTime? createdAt,
    UserPreferences? preferences,
    UserStats? stats,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      createdAt: createdAt ?? this.createdAt,
      preferences: preferences ?? this.preferences,
      stats: stats ?? this.stats,
    );
  }

  /// 获取显示用的头像（如果没有头像则返回默认头像）
  String get displayAvatar {
    return avatarUrl ?? 'https://ui-avatars.com/api/?name=${Uri.encodeComponent(name)}&background=FF6B35&color=fff';
  }

  /// 获取显示用的姓名首字母
  String get initials {
    final words = name.trim().split(' ');
    if (words.length >= 2) {
      return '${words[0][0]}${words[1][0]}'.toUpperCase();
    } else {
      return name.isNotEmpty ? name[0].toUpperCase() : 'U';
    }
  }
}

/// 用户偏好设置
class UserPreferences {
  final List<String> dietaryRestrictions;  // 饮食限制（如：素食、无糖等）
  final List<String> allergies;            // 过敏信息
  final List<String> favoriteCategories;   // 喜欢的食谱分类
  final List<String> dislikedIngredients;  // 不喜欢的食材
  final String skillLevel;                 // 烹饪技能水平（初学者、中级、高级）
  final int maxCookTime;                   // 最大可接受烹饪时间（分钟）
  final bool showNutritionalInfo;          // 是否显示营养信息
  final bool enableNotifications;          // 是否启用通知
  final String language;                   // 语言设置
  final String measurementUnit;            // 计量单位（公制、英制）

  const UserPreferences({
    this.dietaryRestrictions = const [],
    this.allergies = const [],
    this.favoriteCategories = const [],
    this.dislikedIngredients = const [],
    this.skillLevel = '初学者',
    this.maxCookTime = 120,
    this.showNutritionalInfo = true,
    this.enableNotifications = true,
    this.language = 'zh',
    this.measurementUnit = '公制',
  });

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      dietaryRestrictions: List<String>.from(json['dietaryRestrictions'] as List? ?? []),
      allergies: List<String>.from(json['allergies'] as List? ?? []),
      favoriteCategories: List<String>.from(json['favoriteCategories'] as List? ?? []),
      dislikedIngredients: List<String>.from(json['dislikedIngredients'] as List? ?? []),
      skillLevel: json['skillLevel'] as String? ?? '初学者',
      maxCookTime: json['maxCookTime'] as int? ?? 120,
      showNutritionalInfo: json['showNutritionalInfo'] as bool? ?? true,
      enableNotifications: json['enableNotifications'] as bool? ?? true,
      language: json['language'] as String? ?? 'zh',
      measurementUnit: json['measurementUnit'] as String? ?? '公制',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dietaryRestrictions': dietaryRestrictions,
      'allergies': allergies,
      'favoriteCategories': favoriteCategories,
      'dislikedIngredients': dislikedIngredients,
      'skillLevel': skillLevel,
      'maxCookTime': maxCookTime,
      'showNutritionalInfo': showNutritionalInfo,
      'enableNotifications': enableNotifications,
      'language': language,
      'measurementUnit': measurementUnit,
    };
  }

  UserPreferences copyWith({
    List<String>? dietaryRestrictions,
    List<String>? allergies,
    List<String>? favoriteCategories,
    List<String>? dislikedIngredients,
    String? skillLevel,
    int? maxCookTime,
    bool? showNutritionalInfo,
    bool? enableNotifications,
    String? language,
    String? measurementUnit,
  }) {
    return UserPreferences(
      dietaryRestrictions: dietaryRestrictions ?? this.dietaryRestrictions,
      allergies: allergies ?? this.allergies,
      favoriteCategories: favoriteCategories ?? this.favoriteCategories,
      dislikedIngredients: dislikedIngredients ?? this.dislikedIngredients,
      skillLevel: skillLevel ?? this.skillLevel,
      maxCookTime: maxCookTime ?? this.maxCookTime,
      showNutritionalInfo: showNutritionalInfo ?? this.showNutritionalInfo,
      enableNotifications: enableNotifications ?? this.enableNotifications,
      language: language ?? this.language,
      measurementUnit: measurementUnit ?? this.measurementUnit,
    );
  }

  /// 检查食谱是否符合用户偏好
  bool isRecipeCompatible(Recipe recipe) {
    // 检查烹饪时间
    if (recipe.cookTime > maxCookTime) {
      return false;
    }

    // 检查饮食限制
    for (final restriction in dietaryRestrictions) {
      if (!recipe.tags.contains(restriction)) {
        return false;
      }
    }

    // 检查过敏原
    for (final allergy in allergies) {
      if (recipe.ingredients.any((ingredient) => 
        ingredient.name.toLowerCase().contains(allergy.toLowerCase()))) {
        return false;
      }
    }

    // 检查不喜欢的食材
    for (final disliked in dislikedIngredients) {
      if (recipe.ingredients.any((ingredient) => 
        ingredient.name.toLowerCase().contains(disliked.toLowerCase()))) {
        return false;
      }
    }

    return true;
  }
}

/// 用户统计数据
class UserStats {
  final int favoriteRecipes;    // 收藏的食谱数量
  final int cookedRecipes;      // 已制作的食谱数量
  final int sharedRecipes;      // 分享的食谱数量
  final int following;          // 关注的用户数量
  final int followers;          // 粉丝数量
  final double averageRating;   // 平均评分
  final int totalCookTime;      // 总烹饪时间（分钟）
  final Map<String, int> categoryStats; // 各分类制作统计

  const UserStats({
    this.favoriteRecipes = 0,
    this.cookedRecipes = 0,
    this.sharedRecipes = 0,
    this.following = 0,
    this.followers = 0,
    this.averageRating = 0.0,
    this.totalCookTime = 0,
    this.categoryStats = const {},
  });

  factory UserStats.fromJson(Map<String, dynamic> json) {
    return UserStats(
      favoriteRecipes: json['favoriteRecipes'] as int? ?? 0,
      cookedRecipes: json['cookedRecipes'] as int? ?? 0,
      sharedRecipes: json['sharedRecipes'] as int? ?? 0,
      following: json['following'] as int? ?? 0,
      followers: json['followers'] as int? ?? 0,
      averageRating: (json['averageRating'] as num?)?.toDouble() ?? 0.0,
      totalCookTime: json['totalCookTime'] as int? ?? 0,
      categoryStats: Map<String, int>.from(json['categoryStats'] as Map? ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'favoriteRecipes': favoriteRecipes,
      'cookedRecipes': cookedRecipes,
      'sharedRecipes': sharedRecipes,
      'following': following,
      'followers': followers,
      'averageRating': averageRating,
      'totalCookTime': totalCookTime,
      'categoryStats': categoryStats,
    };
  }

  UserStats copyWith({
    int? favoriteRecipes,
    int? cookedRecipes,
    int? sharedRecipes,
    int? following,
    int? followers,
    double? averageRating,
    int? totalCookTime,
    Map<String, int>? categoryStats,
  }) {
    return UserStats(
      favoriteRecipes: favoriteRecipes ?? this.favoriteRecipes,
      cookedRecipes: cookedRecipes ?? this.cookedRecipes,
      sharedRecipes: sharedRecipes ?? this.sharedRecipes,
      following: following ?? this.following,
      followers: followers ?? this.followers,
      averageRating: averageRating ?? this.averageRating,
      totalCookTime: totalCookTime ?? this.totalCookTime,
      categoryStats: categoryStats ?? this.categoryStats,
    );
  }

  /// 获取格式化的总烹饪时间
  String get formattedTotalCookTime {
    if (totalCookTime < 60) {
      return '${totalCookTime}分钟';
    } else {
      final hours = totalCookTime ~/ 60;
      final minutes = totalCookTime % 60;
      return minutes > 0 ? '${hours}小时${minutes}分钟' : '${hours}小时';
    }
  }

  /// 获取最喜欢的食谱分类
  String? get favoriteCategory {
    if (categoryStats.isEmpty) return null;
    
    var maxCount = 0;
    String? maxCategory;
    
    categoryStats.forEach((category, count) {
      if (count > maxCount) {
        maxCount = count;
        maxCategory = category;
      }
    });
    
    return maxCategory;
  }
}

/// 用户成就模型
class UserAchievement {
  final String id;
  final String title;
  final String description;
  final String iconUrl;
  final DateTime unlockedAt;
  final bool isUnlocked;

  const UserAchievement({
    required this.id,
    required this.title,
    required this.description,
    required this.iconUrl,
    required this.unlockedAt,
    this.isUnlocked = false,
  });

  factory UserAchievement.fromJson(Map<String, dynamic> json) {
    return UserAchievement(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      iconUrl: json['iconUrl'] as String,
      unlockedAt: DateTime.parse(json['unlockedAt'] as String),
      isUnlocked: json['isUnlocked'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'iconUrl': iconUrl,
      'unlockedAt': unlockedAt.toIso8601String(),
      'isUnlocked': isUnlocked,
    };
  }
}