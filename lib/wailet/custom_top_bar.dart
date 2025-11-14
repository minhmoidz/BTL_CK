import 'package:flutter/material.dart';

class CustomTopBar extends StatelessWidget {
  final String appName;
  final String? userName;
  final VoidCallback? onAvatarTap;

  const CustomTopBar({
    super.key,
    this.appName = 'Nhớ App',
    this.userName,
    this.onAvatarTap, required void Function() onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      child: Row(
        children: [
          // Avatar người dùng
          GestureDetector(
            onTap: onAvatarTap,
            child: CircleAvatar(
              radius: 22,
              backgroundColor: Colors.green[100],
              child: const Icon(
                Icons.person,
                color: Colors.green,
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Tên app + (tuỳ chọn) tên user
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  appName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (userName != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    'Xin chào, $userName 👋',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ]
              ],
            ),
          ),

          // Icon thông báo
          IconButton(
            onPressed: () {
              // Điều hướng tới trang thông báo
              Navigator.pushNamed(context, '/notifications');
            },
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(
                  Icons.notifications_none_rounded,
                  size: 28,
                ),
                // Chấm đỏ nhỏ báo có thông báo (fake trước, sau này bạn gắn logic)
                Positioned(
                  right: 0,
                  top: 2,
                  child: Container(
                    width: 9,
                    height: 9,
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
