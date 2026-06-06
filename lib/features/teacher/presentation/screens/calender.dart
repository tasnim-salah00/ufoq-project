import 'dart:ui';
import 'package:flutter/material.dart';
import '../widgets/build_appBar.dart';

class calender extends StatefulWidget {
  const calender({super.key});

  @override
  State<calender> createState() => _TeacherSchedulePageState();
}

class _TeacherSchedulePageState extends State<calender> {
  int selectedDayIndex = 0;

  final List<String> days = [
    "الأحد",
    "الأثنين",
    "الثلاثاء",
    "الأربعاء",
    "الخميس",
  ];

  final Map<int, List<Map<String, dynamic>>> weeklySchedule = {
    0: [
      {
        "time": "08:00 ص",
        "subject": "رياضيات - جبر",
        "room": "الثامن",
        "color": Colors.cyanAccent
      },
      {
        "time": "10:15 ص",
        "subject": "رياضيات - هندسة",
        "room": "التاسع",
        "color": Colors.purpleAccent
      },
      {
        "time": "12:30 م",
        "subject": "نشاط لاصفي",
        "room": "القاعة الكبرى",
        "color": Colors.orangeAccent
      },
    ],
    1: [
      {
        "time": "08:00 ص",
        "subject": "فيزياء",
        "room": "التاسع",
        "color": Colors.redAccent
      },
      {
        "time": "09:30 ص",
        "subject": "كيمياء",
        "room": "الثامن",
        "color": Colors.greenAccent
      },
    ],
    2: [
      {
        "time": "11:00 ص",
        "subject": "رياضيات - جبر",
        "room": "السابع",
        "color": Colors.cyanAccent
      },
      {
        "time": "01:00 م",
        "subject": "مذاكرة مفاجئة",
        "room": "الثامن",
        "color": Colors.pinkAccent
      },
    ],
    3: [
      {
        "time": "08:30 ص",
        "subject": "علوم حيوية",
        "room": "التاسع",
        "color": Colors.lightGreenAccent
      },
      {
        "time": "10:15 ص",
        "subject": "رياضيات - هندسة",
        "room": "الثامن",
        "color": Colors.purpleAccent
      },
    ],
    4: [
      {
        "time": "09:00 ص",
        "subject": "مراجعة عامة",
        "room": "القاعة الكبرى",
        "color": Colors.amberAccent
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> todayLessons =
        weeklySchedule[selectedDayIndex] ?? [];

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
                title: 'جدول الحصص',
              ),
              const SizedBox(
                height: 30,
              ),
              SizedBox(
                height: 90,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),
                  itemCount: days.length,
                  itemBuilder: (context, index) => _buildDayItem(index),
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  "حصص اليوم",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
              Expanded(
                child: todayLessons.isEmpty
                    ? const Center(
                        child: Text(
                          "لا يوجد حصص لهذا اليوم",
                          style: TextStyle(color: Colors.white54, fontSize: 16),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(20),
                        itemCount: todayLessons.length,
                        itemBuilder: (context, index) {
                          var lesson = todayLessons[index];
                          return _buildLessonTile(
                            lesson["time"],
                            lesson["subject"],
                            lesson["room"],
                            lesson["color"],
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDayItem(int index) {
    bool isSelected = selectedDayIndex == index;
    return GestureDetector(
      onTap: () => setState(() => selectedDayIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(right: 12),
        width: 70,
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.white.withOpacity(0.2)
              : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? Colors.cyanAccent.withOpacity(0.5)
                : Colors.white60,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              days[index],
              style: TextStyle(
                color: isSelected ? Colors.cyanAccent : Colors.white,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLessonTile(
    String time,
    String subject,
    String room,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      height: 100,
      child: Row(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                time,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Container(
                width: 2,
                height: 40,
                color: Colors.white12,
              ),
            ],
          ),
          const SizedBox(
            width: 20,
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    border: Border(
                      right: BorderSide(
                        color: color,
                        width: 4,
                      ),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        subject,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            color: Colors.white54,
                            size: 16,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Text(
                            room,
                            style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
