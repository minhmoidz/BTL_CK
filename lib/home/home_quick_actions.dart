import 'package:flutter/material.dart';

enum HomeSubPage {
  main,
  check,
  timeManagement,
  memory,
}

class HomeQuickActions extends StatelessWidget {
  final void Function(HomeSubPage) onActionSelected;

  const HomeQuickActions({
    super.key,
    required this.onActionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildActionCard(
            title: "Kiểm tra",
            number: "123",
            bgColor: Colors.green[100]!,
            icon: Icons.book,
            iconColor: Colors.green,
            onTap: () => onActionSelected(HomeSubPage.check),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildActionCard(
            title: "Quản lý thời gian",
            number: "112",
            bgColor: Colors.blue[100]!,
            icon: Icons.calendar_month_outlined,
            iconColor: Colors.blue,
            onTap: () => onActionSelected(HomeSubPage.timeManagement),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildActionCard(
            title: "Kỉ niệm",
            number: "180",
            bgColor: Colors.orange[100]!,
            icon: Icons.image_sharp,
            iconColor: Colors.orange,
            onTap: () => onActionSelected(HomeSubPage.memory),
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required String title,
    required String number,
    required Color bgColor,
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.green, width: 1),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 24,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              number,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
