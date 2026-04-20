import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/ai_provider_factory.dart';
import './ai_provider.dart';

final aiProviderProvider = StateNotifierProvider<AIProviderNotifier, AIProvider?>((ref) {
  return AIProviderNotifier();
});

class AIProviderNotifier extends StateNotifier<AIProvider?> {
  AIProviderNotifier() : super(null);

  Future<void> initialize() async {
    state = await AIProviderFactory.create();
  }

  Future<void> switchToLocal() async {
    state = await AIProviderFactory.createLocalAI();
  }

  Future<void> disable() async {
    state = AIProviderFactory.createNoneAI();
  }

  Future<bool> isAvailable() async {
    return state?.isAvailable() ?? false;
  }

  String get providerName {
    return state?.providerName ?? '未初始化';
  }

  AIProviderType get providerType {
    return state?.providerType ?? AIProviderType.none;
  }
}