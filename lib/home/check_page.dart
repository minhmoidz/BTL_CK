import 'package:flutter/material.dart';

import '../wailet/main_scaffold.dart';


class CheckPage extends StatelessWidget {
  const CheckPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainScaffold(
      currentIndex: 0,      // vẫn là nhóm Home
      userName: 'Minh',     // sau này bạn thay bằng tên user thực
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: const [
            Text(
              'Kiểm tra',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Đây là trang Kiểm tra. Bạn có thể xây chức năng làm bài test, checklist, câu hỏi tâm lý, v.v. tại đây.',
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 24),
            Card(
              elevation: 0,
              child: ListTile(
                leading: Icon(Icons.assignment_outlined),
                title: Text('Bài kiểm tra ví dụ'),
                subtitle: Text('Nhấn vào để làm bài kiểm tra demo...'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
