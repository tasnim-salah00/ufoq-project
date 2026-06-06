import 'package:flutter/material.dart';
import 'package:ofuq/features/teacher/presentation/screens/chats.dart';
import 'package:ofuq/features/teacher/presentation/screens/home.dart';
import 'package:ofuq/features/teacher/presentation/screens/profile.dart';
import 'package:ofuq/features/teacher/presentation/screens/settings.dart';

void main() {
  runApp(const teacher_app());
}

class teacher_app extends StatefulWidget {
  const teacher_app({super.key});

  @override
  State<teacher_app> createState() => teacher_app_state();
}

class teacher_app_state extends State<teacher_app> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const teacher_home(),
    teacher_chats(),
    const teacher_profile(),
    setting_teacher(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Cairo',
      ),
      home: Scaffold(
        extendBody: true,
        backgroundColor: const Color(0xFF2D1B36),
        bottomNavigationBar: Container(
          padding:EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: Color(0xFF321940),
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(50),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home, "الرئيسية", 0),
              _buildNavItem(Icons.chat, "المحادثات", 1),
              _buildNavItem(Icons.person, "الملف الشخصي", 2),
              _buildNavItem(Icons.settings, "الإعدادات", 3),
            ],
          ),
        ),
        body: _pages[_currentIndex],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    bool isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? Colors.white : Colors.grey,
            size: isActive ? 30 : 18,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.grey,
              fontSize: isActive ? 14 : 11,
            ),
          ),
        ],
      ),
    );
  }
}
