import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ofuq/features/teacher/presentation/cubit/teacher_cubit.dart';
import 'package:ofuq/features/teacher/presentation/cubit/teacher_state.dart';
import 'package:ofuq/features/teacher/presentation/screens/subclasses.dart';
import '../widgets/curve_background.dart'; // تم الاستدعاء هنا وحذف الكلاس السفلي المكرر

class Classes extends StatefulWidget {
  const Classes({super.key});

  @override
  State<Classes> createState() => Classes_State();
}

class Classes_State extends State<Classes> {
  @override
  void initState() {
    super.initState();
    _fetchClassrooms();
  }

  void _fetchClassrooms() {
    context.read<teacher_cubit>().get_classrooms_cub();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
        Navigator.pop(context);
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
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
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 15.0, bottom: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "الصفوف",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 45),
                  Expanded(
                    child: BlocBuilder<teacher_cubit, teacher_state>(
                      builder: (context, state) {
                        if (state is loading_classrooms) {
                          return const Center(
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  Color(0xFF6A3258)),
                            ),
                          );
                        }
                        if (state is success_classrooms) {
                          return _buildGrid(state.classromms);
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

  Widget _buildGrid(List classrooms) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 15,
        crossAxisSpacing: 15,
        childAspectRatio: 1.1,
      ),
      itemCount: classrooms.length,
      itemBuilder: (context, index) => _glassItem(
        title: classrooms[index].name,
        icon: Icons.groups_outlined,
        onTap: () async {
          final int selectedClassId = classrooms[index].id;
          final String selectedClassName = classrooms[index].name;
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Subclasses(
                classId: selectedClassId,
                className: selectedClassName,
              ),
            ),
          );
          _fetchClassrooms();
        },
      ),
    );
  }

  Widget _glassItem({
    required String title,
    IconData? icon,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color(0xFF6A3258).withOpacity(0.06),
            border:
            Border.all(color: const Color(0xFF6A3258).withOpacity(0.15)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 8,
                offset: const Offset(0, 4),
              )
            ]),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: const Color(0xFF6A3258), size: 38),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF333333),
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}