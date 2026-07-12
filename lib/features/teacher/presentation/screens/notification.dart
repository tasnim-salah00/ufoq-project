import 'dart:ui';
import 'package:flutter/material.dart';
import '../widgets/build_appBar.dart';
import '../widgets/curve_background.dart'; // استيراد الكيرف الخاص بك

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // نفس خلفية شاشات التطبيق السابقة
      body: Stack(
        children: [
          // الخلفية المنحنية العلوية (ارتفاع 280)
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
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: BuildAppbar(
                    title: "الإشعارات",
                  ),
                ),
                const SizedBox(height: 110),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return _buildNotificationCard(
                        title: 'تم رصد غياب جديد',
                        body: 'تم تسجيل غياب للطالب أحمد في حصة الرياضيات.',
                        time: '12:30 م',
                        color: const Color(0xFF8E4A77),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // كرت الإشعار المحدث بدون خطوط عريضة (No Bold)
  Widget _buildNotificationCard({
    required String title,
    required String body,
    required String time,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border(
          right: BorderSide(
            color: color,
            width: 4,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // أيقونة الإشعار
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.10),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.notifications_active,
              color: color,
              size: 22,
            ),
          ),
          const SizedBox(width: 15),

          // نصوص الإشعار (تم إلغاء الـ FontWeight.bold بالكامل هنا)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF2D2D2D),
                    fontSize: 15,
                    // تم حذف خط الـ Bold
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  body,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),

          // الوقت
          Text(
            time,
            style: const TextStyle(
              color: Colors.black38,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}