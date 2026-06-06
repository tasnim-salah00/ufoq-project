import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class CardHome extends StatelessWidget {
  final String icon_path;
  final String description;
  final Color color_of_card;
  final Color color_of_text;
  final VoidCallback onTap;

  const CardHome({
    super.key,
    required this.color_of_card,
    required this.icon_path,
    required this.description,
    required this.color_of_text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: color_of_card),
          boxShadow: [
            BoxShadow(
              color: color_of_card.withOpacity(0.25),
              blurRadius: 15,
              spreadRadius: 0.1,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(17),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  height: 65,
                  width: 120,
                  decoration: const BoxDecoration(
                    color: Colors.transparent,
                  ),
                  child: Lottie.asset(
                      icon_path,
                      width: 200,
                      height: 110
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                     color: color_of_text,
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}