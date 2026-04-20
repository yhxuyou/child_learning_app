import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kids_learning_app/ai/core/ai_provider_notifier.dart';
import 'package:kids_learning_app/core/theme/app_theme.dart';

class AICompanionScreen extends ConsumerStatefulWidget {
  const AICompanionScreen({super.key});

  @override
  ConsumerState<AICompanionScreen> createState() => _AICompanionScreenState();
}

class _AICompanionScreenState extends ConsumerState<AICompanionScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [];
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    // 初始化AI提供者
    ref.read(aiProviderProvider.notifier).initialize();
    // 添加欢迎消息
    _messages.add({
      'role': 'assistant',
      'content': '你好！我是你的AI学习伙伴，有什么可以帮助你的吗？',
    });
  }

  Future<void> _sendMessage() async {
    final message = _messageController.text.trim();
    if (message.isEmpty) return;

    // 添加用户消息
    setState(() {
      _messages.add({
        'role': 'user',
        'content': message,
      });
      _messageController.clear();
      _isTyping = true;
    });

    // 模拟AI回复
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _messages.add({
        'role': 'assistant',
        'content': '我明白了，让我想想... 你可以问我关于学习的问题，比如汉字、拼音、英语或者动物知识！',
      });
      _isTyping = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI学习伙伴'),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: Column(
        children: [
          // 聊天消息列表
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (_isTyping && index == _messages.length) {
                  return _buildMessageBubble(
                    'assistant',
                    '正在思考...',
                    true,
                  );
                }
                final message = _messages[index];
                return _buildMessageBubble(
                  message['role'],
                  message['content'],
                  false,
                );
              },
            ),
          ),

          // 输入框
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: '输入消息...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _sendMessage,
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(12),
                    backgroundColor: AppTheme.primaryColor,
                  ),
                  child: const Icon(Icons.send, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(String role, String content, bool isTyping) {
    return Align(
      alignment: role == 'user' ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: role == 'user' 
              ? AppTheme.primaryColor 
              : AppTheme.backgroundColor,
          border: Border.all(
            color: role == 'user' ? AppTheme.primaryColor : AppTheme.borderColor,
          ),
        ),
        child: Text(
          content,
          style: TextStyle(
            color: role == 'user' ? Colors.white : AppTheme.textPrimary,
          ),
        ),
      ),
    );
  }
}