import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kids_learning_app/ai/model_management/device_checker.dart';
import 'package:kids_learning_app/ai/model_management/model_manager.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // 模拟初始化过程
    await Future.delayed(const Duration(seconds: 2));

    // 检查是否是首次启动
    final isFirstLaunch = await _checkFirstLaunch();

    if (isFirstLaunch) {
      // 首次启动，进入引导页
      context.go('/onboarding');
    } else {
      // 非首次启动，直接进入主页
      context.go('/home');
    }
  }

  Future<bool> _checkFirstLaunch() async {
    // 实际实现应该从本地存储读取
    // 暂时返回true，模拟首次启动
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4A90E2),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 应用Logo
            Container(
              width: 120,
              height: 120,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: const Center(
                child: Text(
                  '启蒙',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4A90E2),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // 应用名称
            const Text(
              '儿童智能启蒙学习',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 48),
            // 加载指示器
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}