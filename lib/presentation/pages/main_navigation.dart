import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sample/constants/colors.dart';
import 'package:sample/constants/strings.dart';
import 'package:sample/presentation/bloc/navigation/navigation_bloc.dart';
import 'package:sample/presentation/bloc/navigation/navigation_event.dart';
import 'package:sample/presentation/pages/category_list.dart';
import 'package:sample/presentation/pages/favorites.dart';
import 'package:sample/presentation/pages/profile.dart';
import 'package:sample/presentation/pages/search.dart';

class MainNavigationScreen extends StatelessWidget {
  const MainNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NavigationBloc(),
      child: const _MainNavigationContent(),
    );
  }
}

class _MainNavigationContent extends StatelessWidget {
  const _MainNavigationContent();

  final List<Widget> _screens = const [
    CategoryListScreen(),
    FavoritesScreen(),
    SearchScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.grey1,
            AppColors.grey2,
            AppColors.grey3,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Scaffold(
        backgroundColor: AppColors.transparent,
        body: BlocBuilder<NavigationBloc, int>(
          builder: (context, currentIndex) {
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _screens[currentIndex],
            );
          },
        ),
        bottomNavigationBar: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: Container(
            padding: const EdgeInsets.only(bottom: 0),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary,
                  AppColors.secondary,
                  // Color(0xFFC020D0),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: BlocBuilder<NavigationBloc, int>(
              builder: (context, currentIndex) {
                return BottomNavigationBar(
                  currentIndex: currentIndex,
                  onTap: (index) {
                    context.read<NavigationBloc>().add(NavigateToTab(index));
                  },
                  backgroundColor: AppColors.transparent,
                  elevation: 0,
                  type: BottomNavigationBarType.fixed,
                  selectedItemColor: AppColors.white,
                  unselectedItemColor: AppColors.white70,
                  items: const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.home),
                      label: AppStrings.home,
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.favorite),
                      label: AppStrings.favorites,
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.search),
                      label: AppStrings.search,
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.person),
                      label: AppStrings.profile,
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}