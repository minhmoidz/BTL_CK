import 'package:flutter/material.dart';
import 'package:gioapp/wailet/bottom_nav_bar.dart';


class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Cài đặt'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: const [
            _SettingsSectionTitle('Chung'),
            _SettingsTile(
              icon: Icons.language,
              title: 'Ngôn ngữ',
              subtitle: 'Tiếng Việt',
            ),
            _SettingsTile(
              icon: Icons.dark_mode_outlined,
              title: 'Giao diện',
              subtitle: 'Sáng',
            ),
            SizedBox(height: 16),
            _SettingsSectionTitle('Thông báo'),
            _SettingsTile(
              icon: Icons.notifications_outlined,
              title: 'Thông báo đẩy',
              subtitle: 'Bật',
            ),
            _SettingsTile(
              icon: Icons.volume_up_outlined,
              title: 'Âm thanh thông báo',
              subtitle: 'Mặc định',
            ),
            SizedBox(height: 16),
            _SettingsSectionTitle('Khác'),
            _SettingsTile(
              icon: Icons.info_outline,
              title: 'Giới thiệu ứng dụng',
              subtitle: 'Phiên bản 1.0.0',
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(currentIndex: 3, onItemSelected: (int value) {  },),
    );
  }
}

class _SettingsSectionTitle extends StatelessWidget {
  final String text;

  const _SettingsSectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: CircleAvatar(
          radius: 18,
          backgroundColor: Colors.grey[100],
          child: Icon(icon, size: 20, color: Colors.grey[800]),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          size: 20,
          color: Colors.grey,
        ),
      ),
    );
  }
}
