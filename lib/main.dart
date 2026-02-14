import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_zag/blocs/todo_cubit/todo_cubit.dart';
import 'package:todo_app_zag/blocs/todo_cubit_new_version/todo_new_version_cubit.dart';
import 'screens/home_screen_v2.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => TodoCubit()),
        BlocProvider(create: (context) => TodoNewVersionCubit()),
      ],
      child: MaterialApp(home: HomeScreenV2()),
    );
  }
}
