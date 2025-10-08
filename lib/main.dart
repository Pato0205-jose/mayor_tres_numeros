import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mayor_tres_numeros/core/theme/theme_config.dart';
import 'package:mayor_tres_numeros/presentation/cubit/number_cubit.dart';
import 'package:mayor_tres_numeros/presentation/pages/home_page.dart';
import 'package:mayor_tres_numeros/service_locator.dart';

void main() {
  setupLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mayor de Tres Números',
      theme: ThemeConfig.lightTheme,
      home: BlocProvider(
        create: (context) => getIt<NumberCubit>(),
        child: const HomePage(),
      ),
    );
  }
}