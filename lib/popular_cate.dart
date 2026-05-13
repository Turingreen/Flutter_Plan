// lib/models/popular_cate.dart
import 'package:flutter/material.dart';
import 'package:flutter_plan/more_detail.dart';
// image_helper not required in this file; keep the file focused on categories

class PopularCategory {
  final String id;  // 改为 String 类型
  final String name;
  final String label;
  final IconData icon;
  final Color color;
  final int tripCount;
  final String description;

  PopularCategory({
    required this.id,
    required this.name,
    required this.label,
    required this.icon,
    required this.color,
    this.tripCount = 0,
    this.description = '',
  });
}

// 修正类名：PopularCategoriesData（保持一致）
class PopularCategoriesData {
  static List<PopularCategory> getCategories() {
    return [
      PopularCategory(
        id: '1',  // String 类型
        name: 'beach',
        label: '海滩',
        icon: Icons.beach_access,
        color: const Color(0xFFF8CDEC),
        tripCount: 156,
        description: '阳光、沙滩、海浪，享受悠闲假期',
      ),
      PopularCategory(
        id: '2',
        name: 'camping',
        label: '露营',
        icon: Icons.cabin,
        color: const Color(0xFF9ED2F7),
        tripCount: 89,
        description: '亲近自然，星空下的浪漫',
      ),
      PopularCategory(
        id: '3',
        name: 'travel',
        label: '旅行',
        icon: Icons.directions_car,
        color: const Color(0xFFCBBB8E),
        tripCount: 234,
        description: '说走就走的冒险',
      ),
      PopularCategory(
        id: '4',
        name: 'food',
        label: '美食',
        icon: Icons.restaurant,
        color: const Color(0xFFFACDCC),
        tripCount: 178,
        description: '品味世界各地美食',
      ),
      PopularCategory(
        id: '5',
        name: 'mountain',
        label: '登山',
        icon: Icons.terrain,
        color: const Color(0xFFA8E6CF),
        tripCount: 67,
        description: '征服高峰，俯瞰世界',
      ),
    ];
  }

  static PopularCategory? getCategoryByName(String name) {
    try {
      return getCategories().firstWhere(
        (cat) => cat.name.toLowerCase() == name.toLowerCase()
      );
    } catch (e) {
      return null;
    }
  }
}

// 美观的分类卡片组件
class PopularCategoryCard extends StatelessWidget {
  final PopularCategory category;
  final VoidCallback? onTap;

  const PopularCategoryCard({
    super.key,
    required this.category,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MoreDetailPage(
              title: category.label,
              categoryId: category.id,
              categoryName: category.name,
            ),
          ),
        );
      },
      child: Container(
        width: 110,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              category.color.withOpacity(0.9),
              category.color.withOpacity(0.6),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: category.color.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              top: -20,
              right: -20,
              child: Icon(
                category.icon,
                size: 80,
                color: Colors.white.withOpacity(0.2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      category.icon,
                      size: 24,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Text(
                    category.label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${category.tripCount}+ 行程',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 横向滚动分类列表
class CategoriesHorizontalList extends StatelessWidget {
  final List<PopularCategory> categories;
  final Function(PopularCategory)? onCategoryTap;

  const CategoriesHorizontalList({
    super.key,
    required this.categories,
    this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return PopularCategoryCard(
            category: categories[index],
            onTap: onCategoryTap != null
                ? () => onCategoryTap!(categories[index])
                : null,
          );
        },
      ),
    );
  }
}