import 'package:flutter/material.dart';
import 'custom_top_bar.dart';
import 'bottom_nav_bar.dart';

class MainScaffold extends StatelessWidget {
  final int currentIndex;
  final Widget body;
  final String appName;
  final String? userName;

  const MainScaffold({
    super.key,
    required this.currentIndex,
    required this.body,
    this.appName = 'Nhớ App',
    this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            CustomTopBar(
              appName: appName,
              userName: userName,
              onAvatarTap: () {
                // nhấn avatar -> sang trang hồ sơ
                Navigator.pushNamed(context, '/profile');
              }, onNotificationTap: () {  },
            ),
            Expanded(
              child: body,
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(currentIndex: currentIndex, onItemSelected: (int value) {  },),
    );
  }
}
