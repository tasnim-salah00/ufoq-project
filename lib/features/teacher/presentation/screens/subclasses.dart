import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ofuq/features/teacher/presentation/cubit/teacher_cubit.dart';
import 'package:ofuq/features/teacher/presentation/cubit/teacher_state.dart';
import 'package:ofuq/features/teacher/presentation/screens/students.dart';

import '../widgets/curve_background.dart';

class Subclasses extends StatefulWidget {
  final int classId;
  final String className;

  const Subclasses({
    super.key,
    required this.classId,
    required this.className,
  });

  @override
  State<Subclasses> createState() => Subclasses_State();
}

class Subclasses_State extends State<Subclasses> {
  @override
  void initState() {
    super.initState();
    _fetchSubclasses();
  }

  void _fetchSubclasses() {
    context.read<teacher_cubit>().get_subclasses_cub(widget.classId);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) {
        if (didPop) return;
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
                  Padding(
                    padding: const EdgeInsets.only(top: 15.0, bottom: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.className,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 45),
                  Expanded(
                    child: BlocBuilder<teacher_cubit, teacher_state>(
                      builder: (context, state) {
                        if (state is loading_subclasses) {
                          return const Center(
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  Color(0xFF6A3258)),
                            ),
                          );
                        }

                        if (state is success_subclasses) {
                          return _buildGrid(state.subclass_list);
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
  Widget _buildGrid(List subclasses) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 15,
        crossAxisSpacing: 15,
        childAspectRatio: 1.1,
      ),
      itemCount: subclasses.length,
      itemBuilder: (context, index) {
        final currentSubclass = subclasses[index];
        return _glassItem(
          title: currentSubclass.subclass_name,
          icon: Icons.door_sliding_outlined,
          onTap: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Students(
                  classroomId: widget.classId,
                  subclassId: currentSubclass.subclass_id,
                  subclassName: currentSubclass.subclass_name,
                ),
              ),
            );
            _fetchSubclasses();
          },
        );
      },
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