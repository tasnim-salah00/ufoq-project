import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ofuq/core/api/dio_consumer.dart';
import 'package:ofuq/features/teacher/data/repositories/teacher_repository.dart';

final locator = GetIt.instance;

Future<void> setupLocator() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  locator.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
  locator.registerLazySingleton<Dio>(() => Dio());
  locator.registerLazySingleton<DioConsumer>(() => DioConsumer(dio: locator<Dio>()));
  locator.registerLazySingleton<teacher_repository>(() => teacher_repository(locator<DioConsumer>(),
    ),
  );
}