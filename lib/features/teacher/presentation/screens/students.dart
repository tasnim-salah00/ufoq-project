import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ofuq/features/teacher/presentation/cubit/teacher_cubit.dart';
import 'package:ofuq/features/teacher/presentation/cubit/teacher_state.dart';
import '../widgets/curve_background.dart';

class Students extends StatefulWidget {
  final int classroomId;
  final int subclassId;
  final String subclassName;

  const Students({
    super.key,
    required this.classroomId,
    required this.subclassId,
    required this.subclassName,
  });

  @override
  State<Students> createState() => Students_state();
}

class Students_state extends State<Students> {
  // 1. تعريف ميكانيزم التحكم بالنص لشريط البحث وقائمة الفلترة
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    context
        .read<teacher_cubit>()
        .get_students_cub(widget.classroomId, widget.subclassId);

    // الاستماع للتغييرات في شريط البحث لتحديث الواجهة فوراً
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose(); // تنظيف الذاكرة
    super.dispose();
  }

  void _goBackWithRefresh() {
    context.read<teacher_cubit>().get_subclasses_cub(widget.classroomId);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (didPop) {
        if (didPop) return;
        _goBackWithRefresh();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 150,
              child: CustomPaint(
                painter: CurvePainter(),
                child: Container(),
              ),
            ),
            SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 15.0, bottom: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.subclassName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 45),

                  // 2. حقن تصميم شريط البحث هنا
                  _buildSearchBar(),

                  Expanded(
                    child: BlocBuilder<teacher_cubit, teacher_state>(
                      builder: (context, state) {
                        if (state is loading_student) {
                          return const Center(
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  Color(0xFF6A3258)),
                            ),
                          );
                        }
                        if (state is success_student) {
                          // تصفية القائمة الأصلية بناءً على نص البحث
                          final filteredStudents = state.students_list.where((student) {
                            final name = student.name.toString().toLowerCase();
                            final query = _searchQuery.toLowerCase();
                            return name.contains(query);
                          }).toList();

                          return _buildStudentsList(filteredStudents);
                        }
                        return const SizedBox();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 3. ويدجت تصميم شريط البحث المتوافق مع ألوان تطبيقكِ الداكنة والخفيفة
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
      child: TextField(
        controller: _searchController,
        textAlign: TextAlign.right, // يدعم الكتابة من اليمين لليستار (العربي) ويقبل الإنجليزي تلقائياً
        decoration: InputDecoration(
          hintText: 'البحث عن طالب...',
          hintStyle: const TextStyle(color: Colors.black38, fontSize: 15),
          prefixIcon: _searchQuery.isNotEmpty
              ? IconButton(
            icon: const Icon(Icons.clear, color: Color(0xFF6A3258)),
            onPressed: () => _searchController.clear(),
          )
              : null,
          suffixIcon: const Icon(Icons.search, color: Color(0xFF6A3258)),
          filled: true,
          fillColor: const Color(0xFF6A3258).withOpacity(0.04),
          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(color: const Color(0xFF6A3258).withOpacity(0.15)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: Color(0xFF6A3258), width: 1.2),
          ),
        ),
      ),
    );
  }

  Widget _buildStudentsList(List students) {
    if (students.isEmpty) {
      return const Center(
        child: Text(
          "لا يوجد نتائج تطابق البحث",
          style: TextStyle(color: Colors.black45, fontSize: 16),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      itemCount: students.length,
      itemBuilder: (context, index) => _glassStudentItem(
        title: students[index].name,
      ),
    );
  }

  Widget _glassStudentItem({
    required String title,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: const Color(0xFF6A3258).withOpacity(0.05),
        border: Border.all(color: const Color(0xFF6A3258).withOpacity(0.12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        child: Row(
          children: [
            const Icon(Icons.arrow_back_ios, color: Colors.black26, size: 14),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF444444),
                fontSize: 16,
              ),
            ),
            const SizedBox(width: 12),
            CircleAvatar(
              radius: 20,
              backgroundColor: const Color(0xFF6A3258).withOpacity(0.15),
              child: const Icon(Icons.person, color: Color(0xFF6A3258)),
            ),
          ],
        ),
      ),
    );
  }
}