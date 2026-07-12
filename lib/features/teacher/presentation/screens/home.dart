import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ofuq/core/api/end_points.dart';
import 'package:ofuq/core/constants/paths.dart';
import 'package:ofuq/core/constants/strings.dart';
import 'package:ofuq/features/teacher/presentation/cubit/teacher_cubit.dart';
import 'package:ofuq/features/teacher/presentation/widgets/box_decoration.dart';
import 'package:ofuq/features/teacher/presentation/widgets/card_home.dart';
import '../../../../core/constants/colors.dart';
import '../cubit/teacher_state.dart';
import '../widgets/curve_background.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => Home_State();
}

class Home_State extends State<Home> {
  @override
  void initState() {
    super.initState();
    _fetchHomeData();
  }

  void _fetchHomeData() {
    context.read<teacher_cubit>().get_profile_home_cub();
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
            height: 160,
            child: CustomPaint(
              painter: CurvePainter(),
              child: Container(),
            ),
          ),
          SafeArea(
            child: BlocBuilder<teacher_cubit, teacher_state>(
              builder: (context, state) {
                if (state is success_prof_home) {
                  final home_model = state.home_prof_mod;
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 8, right: 20, left: 20),
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: AppBoxDecoration.glassDecoration(),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    welcome,
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    '${home_model.teacher_name} - ${home_model.specialization}',
                                    style: const TextStyle(
                                      color: Color(0xFFFFB74D),
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 15),
                              CircleAvatar(
                                radius: 24,
                                backgroundColor: Colors.grey[200],
                                backgroundImage: (home_model.profile_image != null && home_model.profile_image!.isNotEmpty)
                                    ? NetworkImage('${EndPoint.baseUrl}/storage/${home_model.profile_image}')
                                    : AssetImage(profile_pic) as ImageProvider,
                              )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            color: Colors.transparent,
                            child: GridView.builder(
                              padding: const EdgeInsets.only(bottom: 90),
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 12,
                                crossAxisCount: 2,
                                childAspectRatio: 1.24,
                              ),
                              itemCount: 8,
                              itemBuilder: (context, index) {
                                return CardHome(
                                  color_of_card: AppColors.color_of_card[index],
                                  description: description_icon[index],
                                  icon_path: path_of_icons[index],
                                  color_of_text: AppColors.color_of_text[index],
                                  onTap: () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => index_of_pages[index],
                                      ),
                                    );
                                    _fetchHomeData();
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }

                // في حال حدوث خطأ في جلب بيانات الهوم (اختياري لحماية الواجهة)
                if (state is failure_prof_home) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('فشل تحميل بيانات الهوم: ${state.message}', style: const TextStyle(color: Colors.red)),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: _fetchHomeData,
                          child: const Text('إعادة المحاولة'),
                        ),
                      ],
                    ),
                  );
                }

                // مؤشر التحميل ريثما تنتهي دالة الجلب
                return const Center(
                  child: CircularProgressIndicator(color: Color(0xFF8E4A77)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}