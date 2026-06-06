import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BuildAppbar extends StatelessWidget {
  final IconData shape;
  final String title;

  BuildAppbar({
    super.key,
    required this.shape,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: Icon(
              shape,
              color: Colors.white,
            ),
            onPressed: () => Navigator.pop(context),
          ),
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
