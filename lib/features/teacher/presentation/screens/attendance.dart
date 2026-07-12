import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ofuq/features/teacher/presentation/cubit/teacher_cubit.dart';
import 'package:ofuq/features/teacher/presentation/cubit/teacher_state.dart';
import '../../data/models/attendance_model.dart';
import '../widgets/curve_background.dart';

class Attendance extends StatefulWidget {
  const Attendance({super.key});

  @override
  State<Attendance> createState() => _AttendanceState();
}

class _AttendanceState extends State<Attendance> {
  int? selected_month;
  String? myTeacherName;
  final Color curveColor = const Color(0xFF7A3B68);

  @override
  void initState() {
    super.initState();
    context.read<teacher_cubit>().get_profile_home_cub();
  }

  final List<Map<String, dynamic>> months = [
    {'id': 1, 'name': 'يناير\n01', 'color': const Color(0xFFE0F7FA), 'textColor': const Color(0xFF006064)},
    {'id': 2, 'name': 'فبراير\n02', 'color': const Color(0xFFF3E5F5), 'textColor': const Color(0xFF4A148C)},
    {'id': 3, 'name': 'مارس\n03', 'color': const Color(0xFFFFF8E1), 'textColor': const Color(0xFF5D4037)},
    {'id': 4, 'name': 'أبريل\n04', 'color': const Color(0xFFE8F5E9), 'textColor': const Color(0xFF1B5E20)},
    {'id': 5, 'name': 'مايو\n05', 'color': const Color(0xFFE1F5FE), 'textColor': const Color(0xFF01579B)},
    {'id': 6, 'name': 'يونيو\n06', 'color': const Color(0xFFFCE4EC), 'textColor': const Color(0xFF880E4F)},
    {'id': 7, 'name': 'يوليو\n07', 'color': const Color(0xFFE0F2F1), 'textColor': const Color(0xFF004D40)},
    {'id': 8, 'name': 'أغسطس\n08', 'color': const Color(0xFFFFF3E0), 'textColor': const Color(0xFFE65100)},
    {'id': 9, 'name': 'سبتمبر\n09', 'color': const Color(0xFFF9F5FF), 'textColor': const Color(0xFF6941C6)},
    {'id': 10, 'name': 'أكتوبر\n10', 'color': const Color(0xFFECEFF1), 'textColor': const Color(0xFF263238)},
    {'id': 11, 'name': 'نوفمبر\n11', 'color': const Color(0xFFE8EAF6), 'textColor': const Color(0xFF1A237E)},
    {'id': 12, 'name': 'ديسمبر\n12', 'color': const Color(0xFFFFEBEE), 'textColor': const Color(0xFFB71C1C)},
  ];

  @override
  Widget build(BuildContext context) {
    return BlocListener<teacher_cubit, teacher_state>(
      listener: (context, state) {
        if (state is success_prof_home) {
          myTeacherName = state.home_prof_mod.teacher_name;
        }
        if (state is failure_prof_home) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: PopScope(
        canPop: selected_month == null,
        onPopInvoked: (didPop) {
          if (didPop) return;
          if (selected_month != null) {
            setState(() => selected_month = null);
          }
        },
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            backgroundColor: Colors.white,
            body: Stack(
              children: [
                Positioned(top: 0, left: 0, right: 0, height: 160, child: CustomPaint(painter: CurvePainter())),
                SafeArea(
                  child: Column(
                    children: [
                      Container(
                        height: 100,
                        alignment: Alignment.center,
                        child: Text(
                          selected_month == null ? 'اختر الشهر' : 'تفاصيل الحضور',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 20, color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 35),
                      Expanded(
                        child: selected_month == null
                            ? _buildMonthsGrid()
                            : _buildAttendanceDetailsSection(key: ValueKey(selected_month)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAttendanceDetailsSection({Key? key}) {
    return BlocBuilder<teacher_cubit, teacher_state>(
      key: key,
      builder: (context, state) {
        if (state is loading_attendance) return const Center(child: CircularProgressIndicator());
        if (state is failure_attendance) return Center(child: Text(state.message));

        if (state is success_attendance) {
          final List<AttendanceDay> filteredDays = state.periods;
          int presentCount = 0, absentCount = 0, lateCount = 0;
          for (var day in filteredDays) {
            for (var p in day.periods) {
              if (p.status == 'present') presentCount++;
              else if (p.status == 'absent') absentCount++;
              else if (p.status == 'late') lateCount++;
            }
          }
          if (filteredDays.isEmpty) return const Center(child: Text("لا توجد حصص لهذا الشهر"));
          return Column(
            children: [
              _buildStatsRow(presentCount, absentCount, lateCount),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: filteredDays.length,
                  itemBuilder: (context, index) => _buildAttendanceDayCard(filteredDays[index]),
                ),
              ),
            ],
          );
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  Widget _buildAttendanceDayCard(AttendanceDay day) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade400),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.calendar_today_outlined, size: 18, color: curveColor),
              const SizedBox(width: 8),
              Text("${day.dayName} - ${day.date}", style: const TextStyle(fontSize: 14, color: Colors.black)),
              const Spacer(),
              _buildStatusBadge(day.periods.first.status),
            ],
          ),
          const Divider(height: 20),
          ...day.periods.map((p) {
            final d = p.periodDetails;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(text: TextSpan(style: const TextStyle(fontSize: 14, color: Colors.black), children: [TextSpan(text: 'الصف: ', style: TextStyle(color: curveColor)), TextSpan(text: '${d.classroomName}')])),
                  const SizedBox(height: 4),
                  RichText(text: TextSpan(style: const TextStyle(fontSize: 14, color: Colors.black), children: [TextSpan(text: 'الشعبة: ', style: TextStyle(color: curveColor)), TextSpan(text: '${d.subclassName}')])),
                  const SizedBox(height: 4),
                  RichText(text: TextSpan(style: const TextStyle(fontSize: 14, color: Colors.black), children: [TextSpan(text: 'الوقت: ', style: TextStyle(color: curveColor)), TextSpan(text: '${d.firstTime} - ${d.lastTime}')])),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    final Color color = status == 'present' ? Colors.green : (status == 'late' ? Colors.orange : Colors.red);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
      child: Text(status == 'present' ? 'حاضر' : (status == 'late' ? 'تأخير' : 'غائب'), style: TextStyle(color: color, fontSize: 12)),
    );
  }

  Widget _buildMonthsGrid() {
    return BlocBuilder<teacher_cubit, teacher_state>(
      builder: (context, state) {
        if (state is loading_prof_home) return const Center(child: CircularProgressIndicator());
        return GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
          itemCount: months.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 20, mainAxisSpacing: 20),
          itemBuilder: (context, index) {
            final month = months[index];
            return GestureDetector(
              onTap: () {
                if (myTeacherName != null) {
                  setState(() => selected_month = month['id']);
                  context.read<teacher_cubit>().get_attendance_cub(myTeacherName!, month['id']);
                } else {
                  context.read<teacher_cubit>().get_profile_home_cub();
                }
              },
              child: Container(
                decoration: BoxDecoration(color: month['color'], shape: BoxShape.circle, border: Border.all(color: month['color'], width: 2), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, offset: const Offset(0, 3))]),
                child: Center(child: Text(month['name'], textAlign: TextAlign.center, style: TextStyle(color: month['textColor'], fontSize: 13, fontWeight: FontWeight.bold))),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildStatsRow(int present, int absent, int late) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.grey.shade300, width: 1), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 5)]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statItem("حاضر", "$present", Colors.green),
          _statItem("غائب", "$absent", Colors.red),
          _statItem("تأخير", "$late", Colors.orange),
        ],
      ),
    );
  }

  Widget _statItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w600)),
      ],
    );
  }
}