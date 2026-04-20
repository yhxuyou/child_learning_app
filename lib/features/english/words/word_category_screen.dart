import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kids_learning_app/core/theme/app_theme.dart';

class WordCategoryScreen extends ConsumerWidget {
  const WordCategoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 单词分类数据
    final categories = [
      {'name': '动物', 'icon': Icons.pets, 'color': const Color(0xFF9013FE)},
      {'name': '水果', 'icon': Icons.fruit_bite, 'color': const Color(0xFFD0021B)},
      {'name': '颜色', 'icon': Icons.color_lens, 'color': const Color(0xFFF5A623)},
      {'name': '数字', 'icon': Icons.numbers, 'color': const Color(0xFF4A90E2)},
      {'name': '身体', 'icon': Icons.accessibility, 'color': const Color(0xFF7ED321)},
      {'name': '交通', 'icon': Icons.directions_car, 'color': const Color(0xFF50E3C2)},
      {'name': '食物', 'icon': Icons.food_bank, 'color': const Color(0xFFBD10E0)},
      {'name': '衣物', 'icon': Icons.checkroom, 'color': const Color(0xFFB8E986)},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('英文单词'),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: categories.map((category) {
            return GestureDetector(
              onTap: () {
                // 导航到单词列表页
                // context.push('/home/english/words/list', extra: category);
              },
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [category['color']!.withOpacity(0.9), category['color']!.withOpacity(0.7)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        category['icon'] as IconData, 
                        size: 50,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        category['name']!, 
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}