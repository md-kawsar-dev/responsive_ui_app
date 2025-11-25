import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_ui_app/core/responsive/responsive_layout.dart';

import 'core/them/app_theme.dart';
import 'core/them/theme_cubit.dart';

void main() {
  return runApp(
    MultiBlocProvider(
      providers: [BlocProvider(create: (_) => ThemeCubit())],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: ResponsiveLayout(
            mobile: _mobileLayout(),
            tablet: _tabletLayout(),
          ),
        );
      },
    );
  }

  Widget _mobileLayout() {
    return Scaffold(body: Center(child: Text("Mobile Layout")));
  }

  Widget _tabletLayout() {
    return Scaffold(body: Center(child: Text("Tablet Layout")));
  }
}
