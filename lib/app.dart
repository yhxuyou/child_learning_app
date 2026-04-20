import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kids_learning_app/core/theme/app_theme.dart';
import 'package:kids_learning_app/features/splash/splash_screen.dart';
import 'package:kids_learning_app/features/onboarding/onboarding_screen.dart';
import 'package:kids_learning_app/features/home/home_screen.dart';
import 'package:kids_learning_app/features/character/character_list_screen.dart';
import 'package:kids_learning_app/features/pinyin/pinyin_list_screen.dart';
import 'package:kids_learning_app/features/english/alphabet/alphabet_screen.dart';
import 'package:kids_learning_app/features/english/words/word_category_screen.dart';
import 'package:kids_learning_app/features/animal/animal_gallery_screen.dart';
import 'package:kids_learning_app/features/ai_companion/ai_companion_screen.dart';
import 'package:kids_learning_app/features/parent/parent_login_screen.dart';
import 'package:kids_learning_app/features/parent/parent_dashboard_screen.dart';
import 'package:kids_learning_app/di/injection.dart';

class KidsLearningApp extends StatelessWidget {
  const KidsLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 初始化依赖注入
    configureInjection();

    final router = GoRouter(
      initialLocation: '/splash',
      routes: [
        GoRoute(
          path: '/splash',
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: '/onboarding',
          builder: (context, state) => const OnboardingScreen(),
        ),
        GoRoute(
          path: '/home',
          builder: (context, state) => const HomeScreen(),
          routes: [
            GoRoute(
              path: 'character',
              builder: (context, state) => const CharacterListScreen(),
            ),
            GoRoute(
              path: 'pinyin',
              builder: (context, state) => const PinyinListScreen(),
            ),
            GoRoute(
              path: 'english/alphabet',
              builder: (context, state) => const AlphabetScreen(),
            ),
            GoRoute(
              path: 'english/words',
              builder: (context, state) => const WordCategoryScreen(),
            ),
            GoRoute(
              path: 'animal',
              builder: (context, state) => const AnimalGalleryScreen(),
            ),
            GoRoute(
              path: 'ai_companion',
              builder: (context, state) => const AICompanionScreen(),
            ),
            GoRoute(
              path: 'parent',
              builder: (context, state) => const ParentLoginScreen(),
              routes: [
                GoRoute(
                  path: 'dashboard',
                  builder: (context, state) => const ParentDashboardScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    );

    return MaterialApp.router(
      routerConfig: router,
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      title: '儿童智能启蒙学习',
    );
  }
}