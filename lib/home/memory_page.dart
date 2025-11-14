import 'package:flutter/material.dart';

import '../wailet/main_scaffold.dart';


class MemoryPage extends StatelessWidget {
  const MemoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainScaffold(
      currentIndex: 0,
      userName: 'Minh',
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: const [
            Text(
              'Kỉ niệm',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Nơi lưu giữ những kỉ niệm, nhật ký, hình ảnh, khoảnh khắc quan trọng của bạn.',
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 24),
            Card(
              elevation: 0,
              child: ListTile(
                leading: Icon(Icons.image_outlined),
                title: Text('Kỉ niệm ví dụ'),
                subtitle: Text('Bạn có thể hiển thị danh sách kỉ niệm, album ảnh ở đây.'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
