import 'dart:ui';
import 'package:flutter/material.dart';

class homework extends StatefulWidget {
  const homework({super.key});

  @override
  State<homework> createState() => homework_state();
}

class homework_state extends State<homework> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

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
              _buildTabBar(),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildAssignmentsList(isCompleted: false), // الواجبات الجديدة
                    _buildAssignmentsList(isCompleted: true),  // الواجبات المنتهية
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFFD276FF),
        child: const Icon(Icons.add_task, color: Colors.white),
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
            "الواجبات المدرسية",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
            ),
          ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      height: 45,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: const Color(0xFFD276FF).withOpacity(0.3),
        ),
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white38,
        labelStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold),
        tabs: const [
          Tab(text: "الواجبات الحالية"),
          Tab(text: "تم التسليم"),
        ],
      ),
    );
  }

  Widget _buildAssignmentsList({required bool isCompleted}) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 4,
      itemBuilder: (context, index) => _assignmentCard(isCompleted),
    );
  }

  Widget _assignmentCard(bool isCompleted) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.05)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: isCompleted ? Colors.green.withOpacity(0.2) : Colors.orange.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        isCompleted ? "مكتمل" : "متبقي يومان",
                        style: TextStyle(
                          color: isCompleted ? Colors.greenAccent : Colors.orangeAccent,
                          fontSize: 10,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                    const Text(
                      "حل تمارين المثلثات",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16, fontFamily: 'Cairo'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  "مادة الرياضيات - الصف التاسع / أ",
                  style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 13, fontFamily: 'Cairo'),
                ),
                const Divider(color: Colors.white10, height: 25),
                Row(
                  children: [
                    const Icon(Icons.attach_file, color: Colors.white38, size: 16),
                    const SizedBox(width: 5),
                    const Text("ملف مرفق (PDF)", style: TextStyle(color: Colors.white38, fontSize: 12)),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD276FF).withOpacity(0.2),
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Text(
                        isCompleted ? "عرض التصحيح" : "رفع الحل",
                        style: const TextStyle(color: Colors.white, fontSize: 12, fontFamily: 'Cairo'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}