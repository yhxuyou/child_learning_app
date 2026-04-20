import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kids_learning_app/core/theme/app_theme.dart';

class CharacterListScreen extends ConsumerWidget {
  const CharacterListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 模拟汉字数据
    final characters = [
      {'char': '人', 'pinyin': 'rén', 'meaning': '人类'}, 
      {'char': '口', 'pinyin': 'kǒu', 'meaning': '嘴巴'},
      {'char': '日', 'pinyin': 'rì', 'meaning': '太阳'},
      {'char': '月', 'pinyin': 'yuè', 'meaning': '月亮'},
      {'char': '水', 'pinyin': 'shuǐ', 'meaning': '水'},
      {'char': '火', 'pinyin': 'huǒ', 'meaning': '火'},
      {'char': '土', 'pinyin': 'tǔ', 'meaning': '土地'},
      {'char': '金', 'pinyin': 'jīn', 'meaning': '金属'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('识字'),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: characters.length,
          itemBuilder: (context, index) {
            final character = characters[index];
            return GestureDetector(
              onTap: () {
                // 导航到汉字详情页
                // context.push('/home/character/detail', extra: character);
              },
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      character['char']!, 
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      character['pinyin']!, 
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.textSecondary,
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