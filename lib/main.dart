import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ofuq/features/teacher/presentation/cubit/teacher_cubit.dart';
import 'package:ofuq/features/teacher/presentation/screens/setting.dart';
import 'package:ofuq/features/teacher/presentation/screens/teacher_profile.dart'; // تأكدي أن هذا الملف يحتوي على الكلاس TeacherProfileScreen
import 'core/cache/service_locator.dart';
import 'features/teacher/presentation/screens/home.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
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
    const Home(),
    const Center(),
    const TeacherProfile(),
    const SettingTeacherScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider<teacher_cubit>(
      create: (context) => teacher_cubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: 'Cairo',
        ),
        home: Scaffold(
          extendBody: true,
          backgroundColor: Colors.white,
          bottomNavigationBar: Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
            decoration: const BoxDecoration(
              color: Color(0xFF6A3258),
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(35),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home, "الرئيسية", 0),
                _buildNavItem(Icons.chat, "المحادثات", 1),
                _buildNavItem(Icons.person, "الملف الشخصي", 2),
                // الـ Index هنا 2 وسيقوم باستدعاء الـ TeacherProfileScreen
                _buildNavItem(Icons.settings, "الإعدادات", 3),
              ],
            ),
          ),
          body: _pages[_currentIndex],
        ),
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
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        color: Colors.transparent,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? Colors.white : Colors.white54,
              size: isActive ? 25 : 19,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive ? Colors.white : Colors.white54,
                fontSize: isActive ? 14 : 9,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
