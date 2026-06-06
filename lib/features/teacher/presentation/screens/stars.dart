import 'dart:ui';
import 'package:flutter/material.dart';

class give_points extends StatelessWidget {
  const give_points({super.key});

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
              _buildClassSelector(),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  itemCount: 8,
                  itemBuilder: (context, index) => _buildStudentRewardCard(),
                ),
              ),
            ],
          ),
        ),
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
            "منح النقاط والجوائز",
            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'Cairo'),
          ),
          const Icon(Icons.stars, color: Colors.amberAccent, size: 28),
        ],
      ),
    );
  }

  // شريط لاختيار الشعبة بسرعة
  Widget _buildClassSelector() {
    return Container(
      height: 40,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: ["الشعبة أ", "الشعبة ب", "الشعبة ج"].map((className) {
          return Container(
            margin: const EdgeInsets.only(right: 10),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white12),
            ),
            child: Center(
              child: Text(className, style: const TextStyle(color: Colors.white70, fontSize: 12, fontFamily: 'Cairo')),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildStudentRewardCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.05)),
            child: Column(
              children: [
                Row(
                  children: [
                    // عدد النقاط الحالي
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.amberAccent.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.amberAccent.withOpacity(0.3)),
                      ),
                      child: const Row(
                        children: [
                          Text("120", style: TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold)),
                          SizedBox(width: 4),
                          Icon(Icons.auto_awesome, color: Colors.amberAccent, size: 14),
                        ],
                      ),
                    ),
                    const Spacer(),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text("محمد إبراهيم", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                        Text("الصف السابع / أ", style: TextStyle(color: Colors.white38, fontSize: 12, fontFamily: 'Cairo')),
                      ],
                    ),
                    const SizedBox(width: 12),
                    const CircleAvatar(radius: 22, backgroundColor: Colors.white10),
                  ],
                ),
                const Divider(color: Colors.white10, height: 25),
                // أزرار إضافة النقاط السريعة
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _pointButton("+25", Colors.purpleAccent),
                    _pointButton("+10", Colors.cyanAccent),
                    _pointButton("+5", Colors.orangeAccent),
                    const Text("إضافة سريع:", style: TextStyle(color: Colors.white38, fontSize: 11, fontFamily: 'Cairo')),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _pointButton(String label, Color color) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
      ),
    );
  }
}