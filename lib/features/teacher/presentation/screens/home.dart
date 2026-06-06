import 'package:flutter/material.dart';
import 'package:ofuq/core/constants/paths.dart';
import 'package:ofuq/core/constants/strings.dart';
import 'package:ofuq/features/teacher/presentation/widgets/box_decoration.dart';
import 'package:ofuq/features/teacher/presentation/widgets/card_home.dart';
import '../../../../core/constants/colors.dart';

class teacher_home extends StatefulWidget {
  const teacher_home({super.key});

  @override
  State<teacher_home> createState() => teacher_home_state();
}

class teacher_home_state extends State<teacher_home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.only(
          top: 40,
          right: 20,
          left: 20,
          bottom: 20,
        ),
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: AppColors.background),
        ),
        child: Column(
          children: [
            Container(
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
                          fontSize: 18,
                        ),
                      ),
                      const Text(
                        'أستاذ خالد - رياضيات',
                        style: TextStyle(
                          color: Color(0xFFFFB74D),
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.orange.withOpacity(0.5),
                        width: 2,
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage(profile_pic),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Colors.white.withOpacity(0.1),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.4),
                  ),
                ),
                child: GridView.builder(
                  padding: EdgeInsets.zero,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    crossAxisCount: 2,
                    childAspectRatio: 1.18,
                  ),
                  itemCount: 8,
                  itemBuilder: (context, index) {
                    return CardHome(
                      color_of_card: AppColors.color_of_card[index],
                      description: description_icon[index],
                      icon_path: path_of_icons[index],
                      color_of_text: AppColors.color_of_text[index],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => index_of_pages[index],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
            const SizedBox(
              height: 50,
            ),
          ],
        ),
      ),
    );
  }
}
