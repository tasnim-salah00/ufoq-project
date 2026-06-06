import 'dart:ui';
import 'package:flutter/material.dart';

class community extends StatelessWidget {
  const community({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A0B22), Color(0xFF4A2B5D)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              _buildStoryBar(), // شريط الأقسام أو القصص السريعة
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  itemCount: 5,
                  itemBuilder: (context, index) => _buildPostCard(),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFFD276FF),
        child: const Icon(Icons.post_add, color: Colors.white),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            "مجتمع المدرسة",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
            ),
          ),
          const Icon(Icons.notifications_none, color: Colors.white),
        ],
      ),
    );
  }

  // شريط علوي للأقسام (دردشات، تعميمات، فعاليات)
  Widget _buildStoryBar() {
    List<Map<String, dynamic>> categories = [
      {"name": "غرفة المعلمين", "icon": Icons.chat_bubble_outline},
      {"name": "التعميمات", "icon": Icons.campaign_outlined},
      {"name": "الأنشطة", "icon": Icons.auto_awesome_outlined},
      {"name": "المناقشات", "icon": Icons.forum_outlined},
    ];

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.05),
                  border: Border.all(color: const Color(0xFFD276FF).withOpacity(0.3)),
                ),
                child: Icon(categories[index]['icon'], color: Colors.white, size: 25),
              ),
              const SizedBox(height: 8),
              Text(
                categories[index]['name'],
                style: const TextStyle(color: Colors.white70, fontSize: 10, fontFamily: 'Cairo'),
              )
            ],
          );
        },
      ),
    );
  }

  Widget _buildPostCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.05)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text("أ. سارة الأحمد", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                        Text("منذ 15 دقيقة", style: TextStyle(color: Colors.white38, fontSize: 11)),
                      ],
                    ),
                    const SizedBox(width: 12),
                    const CircleAvatar(radius: 20, backgroundColor: Colors.white12),
                  ],
                ),
                const SizedBox(height: 15),
                const Text(
                  "يسرنا إبلاغكم ببدء التسجيل في النادي الصيفي للعلوم. الرجاء من مدرسي العلوم التنسيق مع الإدارة.",
                  textAlign: TextAlign.right,
                  style: TextStyle(color: Colors.white70, height: 1.5, fontFamily: 'Cairo'),
                ),
                const SizedBox(height: 15),
                // أزرار التفاعل
                Row(
                  children: [
                    _postAction(Icons.share_outlined, "مشاركة"),
                    _postAction(Icons.chat_bubble_outline, "12"),
                    _postAction(Icons.favorite_border, "45"),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _postAction(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: Row(
        children: [
          Text(label, style: const TextStyle(color: Colors.white38, fontSize: 12)),
          const SizedBox(width: 5),
          Icon(icon, color: Colors.white38, size: 18),
        ],
      ),
    );
  }
}