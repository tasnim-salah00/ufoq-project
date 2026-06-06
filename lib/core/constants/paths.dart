//Teacher

//home
import 'package:flutter/cupertino.dart';
import 'package:ofuq/features/teacher/presentation/screens/homeworks.dart';
import '../../features/teacher/presentation/screens/calender.dart';
import '../../features/teacher/presentation/screens/community.dart';
import '../../features/teacher/presentation/screens/files_of_students.dart';
import '../../features/teacher/presentation/screens/lose.dart';
import '../../features/teacher/presentation/screens/notifications.dart';
import '../../features/teacher/presentation/screens/stars.dart';
import '../../features/teacher/presentation/screens/state_of_exam.dart';

final List<Widget> index_of_pages = [
  const notifications(),
  const calender(),
  const lose(),
  const state_of_exam(),
  const files_of_students(),
  const community(),
  const give_points(),
  const homework(),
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
