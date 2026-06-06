import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:ofuq/features/teacher/presentation/widgets/build_appBar.dart';

class state_of_exam extends StatelessWidget {
  const state_of_exam({super.key});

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
            colors: [
              Color(0xFF1A0B22),
              Color(0xFF4A2B5D),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              BuildAppbar(
                shape: Icons.arrow_back_ios_outlined,
                title: 'إدارة المذاكرات',
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    _buildClassGroupCard(
                      className: "الصف السابع",
                      sections: [
                        {"name": "7/1", "students": "25"},
                        {"name": "7/2", "students": "28"},
                        {"name": "7/3", "students": "22"},
                        {"name": "7/4", "students": "24"},
                      ],
                    ),
                    _buildClassGroupCard(
                      className: "الصف الثامن",
                      sections: [
                        {"name": "8/1", "students": "30"},
                        {"name": "8/2", "students": "27"},
                        {"name": "8/3", "students": "29"},
                      ],
                    ),
                    _buildClassGroupCard(
                      className: "الصف التاسع",
                      sections: [
                        {"name": "9/1", "students": "32"},
                        {"name": "9/2", "students": "30"},
                        {"name": "9/3", "students": "31"},
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildClassGroupCard({
    required String className,
    required List<Map<String, String>> sections,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        className,
                        style: const TextStyle(
                          color: Color(0xFFFAB0FF),
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      const Icon(
                        Icons.layers_outlined,
                        color: Color(0xFFFAB0FF),
                        size: 25,
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  // reverse: true,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                  ),
                  child: Row(
                    children: sections
                        .map(
                          (section) => _buildSectionItem(section),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionItem(Map<String, String> section) {
    return Container(
      width: 110,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFD276FF).withOpacity(0.4),
        ),
      ),
      child: Column(
        children: [
          Text(
            section['name']!,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            textDirection: TextDirection.rtl,
            children: [
              Text(
                "${section['students']}",
                style: const TextStyle(
                  color: Colors.white54,
                  fontSize: 12,
                ),
              ),
              const SizedBox(
                width: 5,
              ),
              const Text(
                "طالب",
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 12,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
