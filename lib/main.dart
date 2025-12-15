import 'package:bloc_course/app/my_app.dart';
import 'package:bloc_course/core/helpers/my_bloc_observer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Bloc.observer = MyBlocObserver();

  await Hive.initFlutter();
  await Hive.openBox('app_data');

  runApp(const MyApp());
}
