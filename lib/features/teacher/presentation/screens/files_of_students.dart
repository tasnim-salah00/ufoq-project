import 'dart:ui';
import 'package:flutter/material.dart';

class files_of_students extends StatefulWidget {
  const files_of_students({super.key});

  @override
  State<files_of_students> createState() => files_of_students_state();
}

class files_of_students_state extends State<files_of_students> {
  String? selectedClass;
  final List<String> classes = ["الشعبة أ", "الشعبة ب", "الشعبة ج", "الشعبة د"];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: selectedClass == null,
      onPopInvoked: (didPop) {
        if (didPop) return;
        if (selectedClass != null) {
          setState(() => selectedClass = null);
        }
      },
      child: Scaffold(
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
                _buildSimpleHeader(),
                Expanded(
                  child: selectedClass == null ? _buildGrid() : _buildList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSimpleHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
            onPressed: () {
              if (selectedClass != null) {
                setState(() => selectedClass = null);
              } else {
                Navigator.pop(context);
              }
            },
          ),
          Expanded(
            child: Text(
              selectedClass ?? "سجل الطلاب",
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 15,
        crossAxisSpacing: 15,
      ),
      itemCount: classes.length,
      itemBuilder: (context, index) => _glassItem(
        title: classes[index],
        icon: Icons.groups_outlined,
        onTap: () => setState(() => selectedClass = classes[index]),
      ),
    );
  }

  Widget _buildList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: 10,
      itemBuilder: (context, index) => _glassItem(
        title: "أحمد محمود العلي",
        subtitle: "الصف السابع - $selectedClass",
        isStudent: true,
      ),
    );
  }

  Widget _glassItem({
    required String title,
    String? subtitle,
    IconData? icon,
    VoidCallback? onTap,
    bool isStudent = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: isStudent ? 12 : 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFD276FF).withOpacity(0.2)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
              ),
              child: isStudent
                  ? Row(
                children: [
                  const Icon(Icons.arrow_back_ios, color: Colors.white24, size: 14),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(title, style: const TextStyle(color: Color(0xFFE1BEE7), fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                      Text(subtitle ?? "", style: const TextStyle(color: Colors.white60, fontSize: 12, fontFamily: 'Cairo')),
                    ],
                  ),
                  const SizedBox(width: 12),
                  const CircleAvatar(radius: 22, backgroundColor: Colors.white10),
                ],
              )
                  : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: const Color(0xFFD276FF), size: 35),
                  const SizedBox(height: 10),
                  Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontFamily: 'Cairo')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}