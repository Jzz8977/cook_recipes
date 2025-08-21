# 🍳 CookPedia 功能模块文档

根据你提供的UI设计图片，我已经为美食应用创建了完整的功能模块架构。以下是详细说明：

## 📁 项目结构

```
lib/
├── main.dart                    # 应用入口，配置主题和路由
├── models/                      # 数据模型
│   ├── recipe.dart             # 食谱数据模型
│   ├── user.dart               # 用户数据模型
│   └── models.dart             # 模型导出文件
├── theme/                       # 主题系统
│   ├── app_theme.dart          # 主题配置（明暗两套）
│   ├── theme_manager.dart      # 主题管理器
│   ├── app_spacing.dart        # 间距配置
│   ├── app_shadows.dart        # 阴影配置
│   └── theme.dart              # 主题导出文件
├── widgets/                     # 通用组件
│   ├── styled_button.dart      # 样式化按钮
│   ├── styled_card.dart        # 样式化卡片
│   ├── styled_input.dart       # 样式化输入框
│   ├── theme_switcher.dart     # 主题切换组件
│   └── widgets.dart            # 组件导出文件
├── routes/                      # 路由管理
│   └── app_routes.dart         # 应用路由配置
└── pages/                       # 页面模块
    ├── main_navigation_page.dart # 主导航页（底部导航栏）
    ├── onboarding/              # 启动引导模块
    │   ├── welcome_page.dart    # 欢迎页
    │   └── preferences_setup_page.dart # 偏好设置页
    ├── home/                    # 首页模块
    │   └── home_page.dart       # 首页
    ├── search/                  # 搜索模块
    │   └── search_page.dart     # 搜索页
    ├── recipe/                  # 食谱模块
    │   ├── recipe_detail_page.dart # 食谱详情页
    │   └── recipe_list_page.dart   # 食谱列表页
    └── profile/                 # 个人资料模块
        ├── profile_page.dart    # 个人资料页
        └── settings_page.dart   # 设置页
```

## 🏗️ 核心功能模块

### 1. **启动流程模块** (`pages/onboarding/`)
- **欢迎页** (`WelcomePage`): 应用介绍、品牌展示
  - 渐变背景设计
  - 动画效果（淡入、滑动）
  - 主题切换按钮
  - 开始使用/跳过按钮

- **偏好设置页** (`PreferencesSetupPage`): 用户个性化设置
  - 4步设置流程：饮食限制 → 过敏信息 → 喜好分类 → 技能时间
  - 进度指示器
  - 网格选择界面
  - 滑动条时间选择

### 2. **主导航系统** (`main_navigation_page.dart`)
- 底部导航栏（首页、搜索、我的）
- `IndexedStack` 保持页面状态
- 浮动操作按钮（快捷功能）
- 快捷操作面板（拍照识别、创建食谱等）

### 3. **首页模块** (`pages/home/`)
- **欢迎区域**: 个性化问候
- **快速分类**: 早餐、午餐、晚餐、甜点
- **推荐食谱**: 基于用户偏好的智能推荐

### 4. **搜索模块** (`pages/search/`)
- 智能搜索功能（待开发）
- 高级筛选（待开发）
- 搜索历史（待开发）

### 5. **食谱详情模块** (`pages/recipe/`)
- **食谱详情页**: 完整的食谱信息展示
- **食谱列表页**: 分类食谱浏览

### 6. **个人资料模块** (`pages/profile/`)
- **个人中心**: 用户信息、统计数据
- **设置页面**: 应用配置

## 🎨 设计系统

### 主题配置
- **颜色系统**: 橙色主题（美食风格）+ 绿色辅助色
- **明暗主题**: 完整的 Light/Dark 主题支持
- **主题切换**: 多种切换方式（按钮、对话框、面板）

### 组件系统
- **StyledButton**: 4种样式（primary, secondary, outline, text）
- **StyledCard**: 统一的卡片样式，包含特殊的 RecipeCard
- **StyledInput**: 表单输入组件，包含搜索输入框

## 📊 数据模型

### Recipe 模型
```dart
class Recipe {
  final String id, title, description, imageUrl;
  final int cookTime, servings, reviewCount;
  final String difficulty, authorName;
  final double rating;
  final List<String> tags, categories;
  final List<Ingredient> ingredients;
  final List<CookingStep> steps;
  // ... 更多属性和方法
}
```

### User 模型
```dart
class User {
  final String id, name;
  final UserPreferences preferences;
  final UserStats stats;
  // 包含饮食限制、过敏信息、技能水平等
}
```

## 🛠️ 技术架构

### 状态管理
- **Provider**: 全局状态管理
- **ThemeManager**: 主题状态管理
- **ChangeNotifier**: 响应式状态更新

### 路由系统
- **命名路由**: 清晰的路由结构
- **动态路由**: 支持参数传递
- **路由守护**: 错误处理和重定向

### 动画系统
- **页面过渡**: 自定义过渡动画
- **交互动画**: 启动页面动画效果
- **微交互**: 按钮点击、状态变化动画

## 🎯 核心特性

### 1. **个性化推荐系统**
- 基于用户偏好的食谱筛选
- 智能排序和推荐算法
- 用户画像分析

### 2. **智能搜索系统**
- 多维度搜索（食材、类型、时间、难度）
- 搜索建议和自动补全
- 搜索历史和收藏

### 3. **用户体验优化**
- 流畅的动画效果
- 响应式设计
- 无障碍访问支持
- 离线功能支持

### 4. **社交功能**
- 用户分享和点赞
- 评论和评分系统
- 关注和粉丝功能

## 📱 用户流程

1. **首次启动**: 欢迎页 → 偏好设置 → 主页面
2. **日常使用**: 主页浏览 → 搜索食谱 → 查看详情 → 开始制作
3. **个性化**: 收藏喜欢的食谱 → 调整偏好设置 → 获得更好推荐

## 🚀 下一步开发计划

### 优先级1 - 核心功能
- [ ] 完善首页推荐算法
- [ ] 实现搜索和筛选功能  
- [ ] 开发食谱详情页面
- [ ] 添加用户收藏功能

### 优先级2 - 增强功能
- [ ] 用户注册登录系统
- [ ] 食谱创建和编辑
- [ ] 社交分享功能
- [ ] 离线下载功能

### 优先级3 - 高级功能
- [ ] AI拍照识别食谱
- [ ] 智能购物清单
- [ ] 营养分析功能
- [ ] 制作定时器

这个模块化的架构设计确保了代码的可维护性和可扩展性，同时提供了优秀的用户体验。你可以根据实际需求逐步实现和优化各个功能模块。