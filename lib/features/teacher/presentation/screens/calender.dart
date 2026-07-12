import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ofuq/features/teacher/presentation/cubit/teacher_state.dart';
import '../../../../core/constants/strings.dart';
import '../cubit/teacher_cubit.dart';
import '../widgets/build_appBar.dart';
import '../widgets/curve_background.dart';

class Calender extends StatefulWidget {
  const Calender({super.key});

  @override
  State<Calender> createState() => Calender_State();
}

class Calender_State extends State<Calender> {
  String? selected_day; // يحتفظ باليوم المحدد دون إعادة تعيينه مع كل Build

  @override
  void initState() {
    super.initState();
    context.read<teacher_cubit>().get_calender_cub();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 280,
            child: CustomPaint(
              painter: CurvePainter(),
              child: Container(),
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BuildAppbar(
                  title: "          " + time_table,
                ),
                const SizedBox(height: 20),

                // شريط الأيام الأفقي كما هي قادمة من السيرفر
                BlocBuilder<teacher_cubit, teacher_state>(
                  builder: (context, state) {
                    if (state is success_calender) {
                      // جلب الأيام الفريدة وتثبيتها كما هي بدون تغيير حالة الأحرف لكي تطابق الريسبونس تماماً
                      final unique_days = state.periods.map((period) => period.day.toString()).toSet().toList();

                      // تحديد اليوم الأول كقيمة افتراضية عند الإقلاع فقط
                      if (selected_day == null && unique_days.isNotEmpty) {
                        selected_day = unique_days.first;
                      }

                      return SizedBox(
                        height: 90,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: unique_days.length,
                          itemBuilder: (context, index) {
                            String day = unique_days[index];
                            bool isSelected = selected_day == day;

                            return _buildDayItem(day, isSelected, () {
                              setState(() {
                                selected_day = day; // التبديل بين الأيام بسلاسة
                              });
                            });
                          },
                        ),
                      );
                    } else if (state is loading_calender) {
                      return const SizedBox(height: 90);
                    }
                    return const SizedBox();
                  },
                ),
                const SizedBox(height: 35),

                // عنوان قائمة الحصص اليومية
                BlocBuilder<teacher_cubit, teacher_state>(
                  builder: (context, state) {
                    if (state is success_calender && selected_day != null) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
                        child: Text(
                          today_table,
                          style: const TextStyle(
                            color: Color(0xFF6A3258),
                            fontSize: 18,
                          ),
                        ),
                      );
                    }
                    return const SizedBox();
                  },
                ),

                // قائمة عرض الحصص المفلترة بحسب اليوم المحدد
                Expanded(
                  child: BlocBuilder<teacher_cubit, teacher_state>(
                    builder: (context, state) {
                      if (state is success_calender) {
                        if (selected_day == null) return const SizedBox();

                        // الفلترة بالتطابق المباشر والمطابق تماماً لنص السيرفر
                        final today_lessons = state.periods
                            .where((period) => period.day.toString() == selected_day)
                            .toList();

                        if (today_lessons.isEmpty) {
                          return const Center(
                            child: Text(
                              "No lessons for this day",
                              style: TextStyle(color: Colors.black45, fontSize: 16),
                            ),
                          );
                        }

                        return ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          itemCount: today_lessons.length,
                          itemBuilder: (context, index) {
                            final lesson = today_lessons[index];

                            // تنسيق وعرض الوقت
                            String formattedTime = lesson.first_time;
                            if (formattedTime.length > 5) {
                              formattedTime = formattedTime.substring(0, 5);
                            }

                            return _buildLessonTile(
                              time: formattedTime,
                              subject: lesson.subject_name,
                              room: lesson.classroom_name,
                              sub_class: lesson.subclass_name,
                              color: const Color(0xFF8E4A77),
                            );
                          },
                        );
                      } else if (state is failure_calender) {
                        return const Center(
                          child: Text("Failed to load time table"),
                        );
                      } else {
                        return const Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFF8E4A77),
                          ),
                        );
                      }
                    },
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ويدجت زر اليوم (يعرض النص القادم من الريسبونس مباشرة)
  Widget _buildDayItem(String day, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.only(right: 12),
        width: 95, // زيادة العرض قليلاً ليتناسب مع الكلمات الإنجليزية المستلمة مثل sunday
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.white.withOpacity(0.28)
              : Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.white : Colors.white24,
            width: isSelected ? 1.6 : 1,
          ),
          boxShadow: isSelected
              ? [BoxShadow(color: Colors.white.withOpacity(0.1), blurRadius: 8)]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              day, // يعرض القيمة كما هي قادمة (مثل sunday أو Sunday)
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLessonTile({
    required String time,
    required String subject,
    required String room,
    required String sub_class,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      height: 95,
      child: Row(
        children: [
          SizedBox(
            width: 55,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  time,
                  style: const TextStyle(
                    color: Color(0xFF6A3258),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  width: 2,
                  height: 35,
                  color: Colors.grey.shade300,
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Container(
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subject,
                    style: const TextStyle(
                      color: Color(0xFF2D2D2D),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: Colors.black45,
                        size: 16,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        "$room   -    $sub_class",
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}