import 'package:flutter/material.dart';
import '../chatbot/chat_page.dart';
import '../chatbot/voice_page.dart';
import '../wailet/bottom_nav_bar.dart';
import '../wailet/custom_top_bar.dart';
import 'home_quick_actions.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _tabIndex = 0; // 0: Home, 1: Profile, 2: Notifications, 3: Settings
  HomeSubPage _homeSubPage = HomeSubPage.main;

  void _onBottomNavTap(int index) {
    setState(() {
      _tabIndex = index;
      if (index != 0) {
        _homeSubPage = HomeSubPage.main;
      }
    });
  }

  void _onQuickAction(HomeSubPage page) {
    setState(() {
      _tabIndex = 0;        // luôn thuộc tab Home
      _homeSubPage = page;  // đổi nội dung bên trong Home
    });
  }

  void _goToNotificationsFromTopBar() {
    setState(() {
      _tabIndex = 2;
    });
  }

  void _goToProfileFromAvatar() {
    setState(() {
      _tabIndex = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            CustomTopBar(
              appName: 'Nhớ App',
              userName: 'Minh', // sau này bạn thay bằng tên user thật
              onAvatarTap: _goToProfileFromAvatar,
              onNotificationTap: _goToNotificationsFromTopBar,
            ),
            Expanded(
              child: IndexedStack(
                index: _tabIndex,
                children: [
                  _buildHomeTab(),
                  _buildProfileTab(),
                  _buildNotificationsTab(),
                  _buildSettingsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _tabIndex,
        onItemSelected: _onBottomNavTap,
      ),
    );
  }

  // ---------- TAB HOME & CÁC SUBPAGE ----------

  Widget _buildHomeTab() {
    switch (_homeSubPage) {
      case HomeSubPage.main:
        return _buildHomeMainContent();
      case HomeSubPage.check:
        return _buildCheckContent();
      case HomeSubPage.timeManagement:
        return _buildTimeManagementContent();
      case HomeSubPage.memory:
        return _buildMemoryContent();
    }
  }

  Widget _buildHomeMainContent() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // Card Chat
            Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Nhắn tin cùng Nhớ",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Cùng Nhớ nhắn tin chia sẻ và thấu hiểu nhau",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ChatPage(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 30,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            "Bắt đầu Chat",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Image.asset(
                        'images/robot.png',
                        width: 100,
                        height: 120,
                        fit: BoxFit.contain,
                      ),
                      Positioned(
                        top: 0,
                        right: -10,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.pink,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "Hi!",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Card Voice
            Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Trò truyện cùng Nhớ",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Cùng Nhớ trao đổi trò chuyện để thấu hiểu nhau",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => VoiceChatPage(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 30,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            "Bắt đầu trò truyện",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      const Icon(
                        Icons.mic,
                        size: 80,
                        color: Colors.blue,
                      ),
                      Positioned(
                        top: 0,
                        right: -10,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "Talk!",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // 3 nút Kiểm tra / Quản lý thời gian / Kỉ niệm
            HomeQuickActions(onActionSelected: _onQuickAction),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckContent() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  setState(() {
                    _homeSubPage = HomeSubPage.main;
                  });
                },
              ),
              const SizedBox(width: 8),
              const Text(
                'Kiểm tra',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Trang này bạn dùng để xây các bài test, câu hỏi,...',
          ),
        ],
      ),
    );
  }

  Widget _buildTimeManagementContent() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  setState(() {
                    _homeSubPage = HomeSubPage.main;
                  });
                },
              ),
              const SizedBox(width: 8),
              const Text(
                'Quản lý thời gian',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Bạn có thể xây to-do list, lịch, nhắc việc ở đây.',
          ),
        ],
      ),
    );
  }

  Widget _buildMemoryContent() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  setState(() {
                    _homeSubPage = HomeSubPage.main;
                  });
                },
              ),
              const SizedBox(width: 8),
              const Text(
                'Kỉ niệm',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Nơi lưu giữ kỉ niệm, nhật ký, hình ảnh,...',
          ),
        ],
      ),
    );
  }

  // ---------- 3 TAB CÒN LẠI: PROFILE / NOTI / SETTINGS ----------

  Widget _buildProfileTab() {
    return const Center(
      child: Text('Trang Hồ sơ (bạn build tiếp ở đây)'),
    );
  }

  Widget _buildNotificationsTab() {
    return const Center(
      child: Text('Trang Thông báo (bạn build tiếp ở đây)'),
    );
  }

  Widget _buildSettingsTab() {
    return const Center(
      child: Text('Trang Cài đặt (bạn build tiếp ở đây)'),
    );
  }
}
