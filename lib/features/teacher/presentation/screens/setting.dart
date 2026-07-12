import 'dart:ui';
import 'package:flutter/material.dart';
import '../widgets/build_appBar.dart';
import '../widgets/curve_background.dart'; // استيراد الكيرف الخاص بك

class SettingTeacherScreen extends StatefulWidget {
  const SettingTeacherScreen({super.key});

  @override
  SettingTeacherScreenState createState() => SettingTeacherScreenState();
}

class SettingTeacherScreenState extends State<SettingTeacherScreen> {
  bool isDarkMode = false; // افتراضيًا مع الواجهة البيضاء الجديدة
  String selectedLanguage = 'العربية';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // الخلفية البيضاء الموحدة للتطبيق
      body: Stack(
        children: [
          // الخلفية المنحنية العلوية الثابتة
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 160,
            child: CustomPaint(
              painter: CurvePainter(),
              child: Container(),
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // الـ AppBar الموحد للتطبيق
                BuildAppbar(
                  title: "          الإعدادات",
                ),
                const SizedBox(height: 60),

                // محتوى الخيارات (الكروت المحدثة)
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    children: [
                      // خيار الوضع الليلي
                      _buildSettingsCard(
                        icon: Icons.dark_mode_outlined,
                        title: 'الوضع الليلي',
                        iconColor: const Color(0xFF8E4A77),
                        trailing: Switch(
                          value: isDarkMode,
                          activeColor: const Color(0xFF8E4A77),
                          activeTrackColor: const Color(0xFF8E4A77).withOpacity(0.3),
                          inactiveThumbColor: Colors.grey.shade400,
                          inactiveTrackColor: Colors.grey.shade200,
                          onChanged: (val) {
                            setState(() => isDarkMode = val);
                          },
                        ),
                      ),
                      const SizedBox(height: 16),

                      // خيار لغة التطبيق
                      _buildSettingsCard(
                        icon: Icons.language_outlined,
                        title: 'لغة التطبيق',
                        iconColor: const Color(0xFF8E4A77),
                        trailing: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: selectedLanguage,
                            dropdownColor: Colors.white,
                            icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black45),
                            style: const TextStyle(
                              color: Color(0xFF2D2D2D),
                              fontSize: 14,
                              fontFamily: 'Cairo',
                              // تم إزالة الـ bold من هنا
                            ),
                            items: ['العربية', 'English'].map((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList(),
                            onChanged: (val) {
                              setState(() => selectedLanguage = val!);
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // خيار تسجيل الخروج
                      _buildSettingsCard(
                        icon: Icons.logout_rounded,
                        title: 'تسجيل الخروج',
                        titleColor: const Color(0xFFEB3131),
                        iconColor: const Color(0xFFEB3131),
                        onTap: () {
                          // منطق تسجيل الخروج هنا
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // بناء كرت الإعدادات بالتصميم الموحد الجديد البارز والنظيف
  Widget _buildSettingsCard({
    required IconData icon,
    required String title,
    Widget? trailing,
    Color titleColor = const Color(0xFF2D2D2D),
    Color iconColor = const Color(0xFF8E4A77),
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          // 🌟 تم إضافة إطار خفيف محيط بالكرت بالكامل لإبراز أبعاده عن الخلفية البيضاء
          border: Border.all(
            color: const Color(0xFF6A3258).withOpacity(0.08),
            width: 1,
          ),
          // 🌟 ظلال مطورة وواسعة تعطي عمقاً غامقاً خلف الكرت ليظهر بوضوح
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6A3258).withOpacity(0.06),
              blurRadius: 14,
              spreadRadius: 1,
              offset: const Offset(0, 6),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // 🌟 خط تمييز عمودي ملون وناعم داخل الكرت كبديل للـ Border الجانبي المتداخل
            Container(
              width: 4,
              height: 36,
              decoration: BoxDecoration(
                color: iconColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 12),

            // حاوية أيقونة الإعداد الملونة بالخلفية الهادئة
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),

            // عنوان الخيار
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: titleColor,
                  fontSize: 15,
                  // تم إزالة الـ bold ليكون الخط ناعماً
                  fontFamily: 'Cairo',
                ),
              ),
            ),
            if (trailing != null)
              trailing
            else if (onTap != null)
              const Icon(
                Icons.arrow_back_ios,
                color: Colors.black26,
                size: 16,
              ),
          ],
        ),
      ),
    );
  }
}