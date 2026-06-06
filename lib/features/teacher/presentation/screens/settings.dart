import 'package:flutter/material.dart';
import 'dart:ui';

class setting_teacher extends StatefulWidget {
  @override
  setting_teacher_state createState() => setting_teacher_state();
}

class setting_teacher_state extends State<setting_teacher> {
  bool isDarkMode = true;
  String selectedLanguage = 'العربية';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1A0B22),
              Color(0xFF4A2B5D),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text(
                  'الإعدادات',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                _buildSettingsCard(
                  icon: Icons.dark_mode_outlined,
                  title: 'الوضع الليلي',
                  trailing: Switch(
                    value: isDarkMode,
                    activeColor: const Color(0xFFCDA6FF),
                    onChanged: (val) {
                      setState(() => isDarkMode = val);
                    },
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                _buildSettingsCard(
                  icon: Icons.language_outlined,
                  title: 'لغة التطبيق',
                  trailing: DropdownButton<String>(
                    value: selectedLanguage,
                    dropdownColor: const Color(0xFF66487D),
                    underline: const SizedBox(),
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                    items: ['العربية', 'English'].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(
                        () => selectedLanguage = val!,
                      );
                    },
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                _buildSettingsCard(
                  icon: Icons.logout_rounded,
                  title: 'تسجيل الخروج',
                  titleColor: const Color(0xffEB3131),
                  iconColor: const Color(0xffEB3131),
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsCard({
    required IconData icon,
    required String title,
    Widget? trailing,
    Color titleColor = Colors.white,
    Color iconColor = const Color(0xFFD6B5FF),
    VoidCallback? onTap,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 10,
          sigmaY: 10,
        ),
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: titleColor,
                      fontSize: 18,
                    ),
                  ),
                ),
                if (trailing != null) trailing,
                if (onTap != null && trailing == null)
                  Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white24,
                    size: 25,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
