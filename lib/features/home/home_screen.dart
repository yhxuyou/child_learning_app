import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kids_learning_app/core/theme/app_theme.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('儿童智能启蒙学习'),
        backgroundColor: AppTheme.primaryColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              context.push('/home/parent');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildModuleCard(
              context,
              title: '识字',
              icon: Icons.menu_book,
              color: const Color(0xFF4A90E2),
              route: '/home/character',
            ),
            _buildModuleCard(
              context,
              title: '拼音',
              icon: Icons.keyboard,
              color: const Color(0xFFF5A623),
              route: '/home/pinyin',
            ),
            _buildModuleCard(
              context,
              title: '英语字母',
              icon: Icons.language,
              color: const Color(0xFF7ED321),
              route: '/home/english/alphabet',
            ),
            _buildModuleCard(
              context,
              title: '英文单词',
              icon: Icons.abc,
              color: const Color(0xFFD0021B),
              route: '/home/english/words',
            ),
            _buildModuleCard(
              context,
              title: '动物百科',
              icon: Icons.pets,
              color: const Color(0xFF9013FE),
              route: '/home/animal',
            ),
            _buildModuleCard(
              context,
              title: 'AI学习伙伴',
              icon: Icons.brain,
              color: const Color(0xFF417505),
              route: '/home/ai_companion',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModuleCard(
    BuildContext context,
    {required String title,
    required IconData icon,
    required Color color,
    required String route}) {
    return GestureDetector(
      onTap: () {
        context.push(route);
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [color.withOpacity(0.9), color.withOpacity(0.7)],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 60,
                color: Colors.white,
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}