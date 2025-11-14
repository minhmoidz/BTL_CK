import 'package:flutter/material.dart';
import 'package:gioapp/wailet/main_scaffold.dart';


class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainScaffold(
      currentIndex: 2,
      userName: 'Minh',
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          // các _NotificationCard mình gửi trước đó
        ],
      ),
    );
  }
}
