import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kids_learning_app/core/theme/app_theme.dart';

class AnimalGalleryScreen extends ConsumerWidget {
  const AnimalGalleryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 模拟动物数据
    final animals = [
      {'name': '猫', 'category': '哺乳', 'image': 'https://via.placeholder.com/200', 'color': const Color(0xFF9013FE)},
      {'name': '狗', 'category': '哺乳', 'image': 'https://via.placeholder.com/200', 'color': const Color(0xFF9013FE)},
      {'name': '鸟', 'category': '鸟类', 'image': 'https://via.placeholder.com/200', 'color': const Color(0xFF4A90E2)},
      {'name': '鱼', 'category': '海洋', 'image': 'https://via.placeholder.com/200', 'color': const Color(0xFF50E3C2)},
      {'name': '蛇', 'category': '爬行', 'image': 'https://via.placeholder.com/200', 'color': const Color(0xFF7ED321)},
      {'name': '蝴蝶', 'category': '昆虫', 'image': 'https://via.placeholder.com/200', 'color': const Color(0xFFBD10E0)},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('动物百科'),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 3/4,
          ),
          itemCount: animals.length,
          itemBuilder: (context, index) {
            final animal = animals[index];
            return GestureDetector(
              onTap: () {
                // 导航到动物详情页
                // context.push('/home/animal/detail', extra: animal);
              },
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                          image: DecorationImage(
                            image: NetworkImage(animal['image']!),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            animal['name']!, 
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            animal['category']!, 
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}