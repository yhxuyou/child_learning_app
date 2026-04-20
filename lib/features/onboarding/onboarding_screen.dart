import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kids_learning_app/ai/model_management/device_checker.dart';
import 'package:kids_learning_app/ai/model_management/model_manager.dart';
import 'package:kids_learning_app/ai/core/ai_provider_notifier.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  int _currentStep = 0;
  DeviceCapability? _deviceCapability;
  bool _isLoading = false;
  int _downloadProgress = 0;

  final List<Widget> _steps = [
    const WelcomeStep(),
    const DeviceCheckStep(),
    const AISelectionStep(),
    const CompleteStep(),
  ];

  @override
  void initState() {
    super.initState();
    _checkDevice();
  }

  Future<void> _checkDevice() async {
    setState(() => _isLoading = true);
    try {
      _deviceCapability = await DeviceChecker.check();
    } catch (e) {
      // 错误处理
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _downloadModel() async {
    setState(() => _isLoading = true);
    try {
      await ModelManager.downloadModel((current, total) {
        setState(() {
          _downloadProgress = (current / total * 100).toInt();
        });
      });
      // 初始化AI提供者
      await ref.read(aiProviderProvider.notifier).switchToLocal();
      _nextStep();
    } catch (e) {
      // 错误处理
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _nextStep() {
    if (_currentStep < _steps.length - 1) {
      setState(() => _currentStep++);
    } else {
      // 完成引导，进入主页
      _completeOnboarding();
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  void _completeOnboarding() {
    // 标记引导完成
    _saveOnboardingComplete();
    // 进入主页
    context.go('/home');
  }

  Future<void> _saveOnboardingComplete() async {
    // 实际实现应该保存到本地存储
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Column(
        children: [
          // 进度指示器
          Container(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _steps.length,
                (index) => Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: index == _currentStep
                        ? const Color(0xFF4A90E2)
                        : const Color(0xFFE0E0E0),
                  ),
                ),
              ),
            ),
          ),

          // 当前步骤内容
          Expanded(
            child: _isLoading
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(height: 16),
                        if (_downloadProgress > 0)
                          Text('下载中: $_downloadProgress%'),
                      ],
                    ),
                  )
                : _steps[_currentStep],
          ),

          // 导航按钮
          Container(
            padding: const EdgeInsets.all(24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_currentStep > 0)
                  ElevatedButton(
                    onPressed: _prevStep,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF4A90E2),
                      side: const BorderSide(color: Color(0xFF4A90E2)),
                    ),
                    child: const Text('上一步'),
                  ),
                if (_currentStep == 0) const SizedBox(width: 80),
                ElevatedButton(
                  onPressed: () {
                    if (_currentStep == 2 && _deviceCapability?.canRunLocalModel == true) {
                      _downloadModel();
                    } else {
                      _nextStep();
                    }
                  },
                  child: Text(
                    _currentStep == _steps.length - 1 ? '完成' : '下一步',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class WelcomeStep extends StatelessWidget {
  const WelcomeStep({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF4A90E2),
            ),
            child: const Center(
              child: Text(
                '启蒙',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            '欢迎使用儿童智能启蒙学习',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            '让我们开始一段有趣的学习之旅吧！',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF666666),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class DeviceCheckStep extends StatelessWidget {
  const DeviceCheckStep({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.devices,
            size: 80,
            color: Color(0xFF4A90E2),
          ),
          const SizedBox(height: 24),
          const Text(
            '设备检测',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            '我们正在检测您的设备性能，为您提供最佳的学习体验',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF666666),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class AISelectionStep extends StatelessWidget {
  const AISelectionStep({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.brain,
            size: 80,
            color: Color(0xFF4A90E2),
          ),
          const SizedBox(height: 24),
          const Text(
            'AI模式选择',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            '您的设备支持本地AI模型，下载后可获得完整的AI体验',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF666666),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          const Text(
            '模型大小：约1.5GB',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF999999),
            ),
          ),
        ],
      ),
    );
  }
}

class CompleteStep extends StatelessWidget {
  const CompleteStep({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.check_circle,
            size: 80,
            color: Color(0xFF7ED321),
          ),
          const SizedBox(height: 24),
          const Text(
            '设置完成',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            '您的应用已准备就绪，开始享受学习的乐趣吧！',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF666666),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
