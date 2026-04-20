import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kids_learning_app/core/theme/app_theme.dart';

class ParentDashboardScreen extends ConsumerWidget {
  const ParentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 模拟学习数据
    final learningData = {
      'totalLearningTime': '120分钟',
      'completedLessons': 15,
      'masteredWords': 80,
      'lastLogin': '今天 14:30',
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('家长中心'),
        backgroundColor: AppTheme.primaryColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.pop();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // 学习概览卡片
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '学习概览',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatItem('总学习时长', learningData['totalLearningTime']!),
                        _buildStatItem('完成课程', '${learningData['completedLessons']}节'),
                        _buildStatItem('掌握单词', '${learningData['masteredWords']}个'),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '最后登录: ${learningData['lastLogin']}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 设置选项
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '设置',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildSettingItem(
                      '学习时长设置',
                      Icons.access_time,
                      () {
                        // 导航到学习时长设置
                      },
                    ),
                    _buildSettingItem(
                      '防沉迷设置',
                      Icons.lock,
                      () {
                        // 导航到防沉迷设置
                      },
                    ),
                    _buildSettingItem(
                      '模块开关',
                      Icons.toggle_on,
                      () {
                        // 导航到模块开关设置
                      },
                    ),
                    _buildSettingItem(
                      'AI设置',
                      Icons.brain,
                      () {
                        // 导航到AI设置
                      },
                    ),
                    _buildSettingItem(
                      '修改密码',
                      Icons.password,
                      () {
                        // 导航到修改密码
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 学习报告
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '学习报告',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildReportItem('每日报告', Icons.calendar_today),
                    _buildReportItem('每周报告', Icons.calendar_view_week),
                    _buildReportItem('错题本', Icons.error_outline),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingItem(String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primaryColor),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  Widget _buildReportItem(String title, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primaryColor),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        // 导航到对应的报告页面
      },
    );
  }
}