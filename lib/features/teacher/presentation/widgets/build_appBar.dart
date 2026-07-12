import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BuildAppbar extends StatelessWidget {
  final String title;

  BuildAppbar({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
            ),
          ),
          const SizedBox(width: 50),
        ],
      ),
    );
  }
}
