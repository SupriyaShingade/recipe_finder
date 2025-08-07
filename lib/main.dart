// main.dart
// ignore_for_file: deprecated_member_use, avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'package:sample/constants/strings.dart';
import 'package:sample/presentation/bloc/category/category_bloc.dart';
import 'package:sample/presentation/bloc/category/category_event.dart';
import 'package:sample/presentation/bloc/favorite/favorite_bloc.dart';
import 'package:sample/presentation/bloc/favorite/favorite_event.dart';
import 'package:sample/presentation/bloc/meal/meal_bloc.dart';
import 'package:sample/presentation/bloc/meal_details/meal_details_bloc.dart';
import 'package:sample/presentation/bloc/search/search_bloc.dart';
import 'package:sample/presentation/pages/main_navigation.dart';
import 'package:sample/repositories/meal_repository_impl.dart';
import 'package:sample/repositories/category_repository_impl.dart';


void main() {
  runApp(const MyApp());
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CategoryBloc>(
          create: (context) => CategoryBloc(categoryRepository: CategoryRepositoryImpl())..add(FetchCategoriesEvent()),
        ),
        BlocProvider<MealBloc>(
          create: (context) => MealBloc(mealRepository: MealRepositoryImpl()),
        ),
        BlocProvider<MealDetailBloc>(
          create: (context) => MealDetailBloc(
            favoriteBloc: context.read<FavoriteBloc>(),
            mealRepository: MealRepositoryImpl(),
          ),
        ),
        BlocProvider<SearchBloc>(
          create: (context) => SearchBloc(mealRepository: MealRepositoryImpl()),
        ),
        BlocProvider<FavoriteBloc>(
          create: (context) => FavoriteBloc()..add(LoadFavoritesEvent()),
        ),
      ],
      child: MaterialApp(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.light(
            primary: Colors.transparent,
            secondary: const Color(0xFF2575FC),
            surface: Colors.white,
            background: const Color(0xFFF5F5F5),
            error: const Color(0xFFE57373),
            onPrimary: Colors.white,
            onSecondary: Colors.white,
            onSurface: const Color(0xFF333333),
            onBackground: const Color(0xFF333333),
            onError: Colors.white,
          ),
          fontFamily: 'Inter',
        ),
        home: const MainNavigationScreen(),
      ),
    );
  }
}
