import 'package:flutter/material.dart';
import 'package:gioapp/wailet/main_scaffold.dart';


class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainScaffold(
      currentIndex: 1,
      userName: 'Minh',
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: const [
            // nội dung mẫu, bạn có thể dùng code mình gửi ở lần trước
          ],
        ),
      ),
    );
  }
}
