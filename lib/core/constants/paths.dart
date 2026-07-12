import 'package:flutter/cupertino.dart';
import 'package:ofuq/features/teacher/presentation/screens/classes.dart';
import 'package:ofuq/features/teacher/presentation/screens/homeworks.dart';
import '../../features/teacher/presentation/screens/attendance.dart';
import '../../features/teacher/presentation/screens/calender.dart';
import '../../features/teacher/presentation/screens/notification.dart';

final List<Widget> index_of_pages = [
  const Notifications(),
  const Calender(),
  const Center(),
  const Attendance(),
  const Classes(),
  const Center(),
  const Center(),
  const HomeworkManagement(),
];

List<String> path_of_icons = [
  'assets/animations/bell notification.json',
  'assets/animations/Calendar Icon.json',
  'assets/animations/Chat.json',
  'assets/animations/exams.json',
  'assets/animations/Glassmorphic folder open Lottie Animation.json',
  'assets/animations/search_users.json',
  'assets/animations/Sparkles Loop Loader ai.json',
  'assets/animations/Writing in Navy.json',
];

String profile_pic = 'assets/images/profile.jpg';
