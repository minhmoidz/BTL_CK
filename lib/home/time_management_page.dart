import 'package:flutter/material.dart';

import '../wailet/main_scaffold.dart';


class TimeManagementPage extends StatelessWidget {
  const TimeManagementPage({super.key});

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
              'Quản lý thời gian',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Trang này dùng để quản lý thời gian, lịch học, lịch làm việc, nhắc nhở, v.v.',
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 24),
            Card(
              elevation: 0,
              child: ListTile(
                leading: Icon(Icons.calendar_month_outlined),
                title: Text('Ví dụ lịch trong ngày'),
                subtitle: Text('Bạn có thể hiển thị timeline, to-do list, nhắc việc...'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
