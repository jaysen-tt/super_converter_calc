import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.retroBeige,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.keyText),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'SETTINGS',
          style: TextStyle(
            color: AppTheme.keyText,
            fontFamily: 'RetroPixel',
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // App Logo / Icon Area
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppTheme.retroBeige,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.8),
                      offset: const Offset(-4, -4),
                      blurRadius: 10,
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      offset: const Offset(4, 4),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    'assets/images/logo.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.calculate,
                        size: 60,
                        color: AppTheme.keyAccent,
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 24),
              
              // App Name
              const Text(
                '换了算',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.keyText,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              
              // Version
              Text(
                'Version 1.0.0',
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: 'RetroPixel',
                  color: AppTheme.keyText.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 48),
              
              // Info Card
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.retroBeige,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppTheme.shadowDark.withOpacity(0.1),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.8),
                      offset: const Offset(-2, -2),
                      blurRadius: 4,
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      offset: const Offset(2, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildSettingItem(
                      context,
                      title: 'Developer',
                      value: '两个像素',
                      icon: Icons.code,
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    _buildSettingItem(
                      context,
                      title: '隐私政策',
                      icon: Icons.privacy_tip_outlined,
                      isLink: true,
                      onTap: () {
                        // Show privacy policy dialog
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            backgroundColor: AppTheme.retroBeige,
                            title: const Text(
                              '隐私政策',
                              style: TextStyle(fontFamily: 'RetroPixel'),
                            ),
                            content: const SingleChildScrollView(
                              child: Text(
                                '隐私政策\n\n'
                                '1. 数据收集：我们不收集任何个人数据。\n'
                                '2. 本地存储：历史记录仅存储在您的设备本地。\n'
                                '3. 无需联网：本应用主要功能可离线运行。\n\n'
                                '联系人：张结松\n'
                                '联系方式：784304770@qq.com',
                                style: TextStyle(height: 1.5),
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text(
                                  '确定',
                                  style: TextStyle(
                                    color: AppTheme.keyAccent,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              
              const Spacer(),
              
              // Footer
              Text(
                '© 2025 Two Pixels',
                style: TextStyle(
                  fontSize: 12,
                  fontFamily: 'RetroPixel',
                  color: AppTheme.keyText.withOpacity(0.4),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingItem(
    BuildContext context, {
    required String title,
    String? value,
    required IconData icon,
    bool isLink = false,
    VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              Icon(icon, size: 20, color: AppTheme.keyText.withOpacity(0.7)),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.keyText,
                  ),
                ),
              ),
              if (value != null)
                Text(
                  value,
                  style: const TextStyle(
                    fontFamily: 'RetroPixel',
                    fontSize: 14,
                    color: AppTheme.keyText,
                  ),
                ),
              if (isLink)
                const Icon(
                  Icons.chevron_right,
                  color: AppTheme.keyText,
                  size: 20,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

