// ignore_for_file: deprecated_member_use

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sample/constants/colors.dart';
import 'package:sample/constants/strings.dart';
import 'package:sample/data/models/category_model.dart';
import 'package:sample/presentation/bloc/favorite/favorite_bloc.dart';
import 'package:sample/presentation/bloc/meal/meal_bloc.dart';
import 'package:sample/presentation/bloc/meal/meal_event.dart';
import 'package:sample/presentation/bloc/meal/meal_state.dart';
import 'package:sample/presentation/bloc/meal_details/meal_details_bloc.dart';
import 'package:sample/presentation/bloc/meal_details/meal_details_event.dart';
import 'package:sample/presentation/pages/meal_details.dart';
import 'package:sample/repositories/meal_repository_impl.dart';

class MealListScreen extends StatelessWidget {
  final Category category;

  const MealListScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final mealBloc = BlocProvider.of<MealBloc>(context)
      ..add(FetchMealsEvent(category.strCategory));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('${category.strCategory} ${AppStrings.meal}s',
            style: const TextStyle(color: AppColors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
        flexibleSpace: Container(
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
        ),
      ),
      body: BlocBuilder<MealBloc, MealState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation(AppColors.primary),
              ),
            );
          } else if (state.error != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, color: AppColors.white, size: 50),
                    const SizedBox(height: 10),
                    Text(
                      '${AppStrings.error}: ${state.error}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.white, fontSize: 16),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: () {
                        mealBloc.add(FetchMealsEvent(category.strCategory));
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text(AppStrings.retry),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.white,
                        foregroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else if (state.meals == null || state.meals!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.restaurant_menu, size: 60, color: AppColors.white),
                  const SizedBox(height: 16),
                  const Text(
                    AppStrings.noMealsForThisCategory,
                    style: TextStyle(fontSize: 18, color: AppColors.white),
                  ),
                ],
              ),
            );
          } else {
            return GridView.builder(
              padding: const EdgeInsets.all(12.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12.0,
                mainAxisSpacing: 12.0,
                childAspectRatio: 0.8,
              ),
              itemCount: state.meals!.length,
              itemBuilder: (context, index) {
                final meal = state.meals![index];
                return Card(
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BlocProvider(
                            create: (context) => MealDetailBloc(
                              favoriteBloc: context.read<FavoriteBloc>(),
                              mealRepository: MealRepositoryImpl(),
                            )..add(FetchMealDetailEvent(meal.idMeal)),
                            child: MealDetailScreen(mealId: meal.idMeal),
                          ),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            AppColors.primary,
                            AppColors.secondary,
                            // Color(0xFFC020D0),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Hero(
                              tag: '${AppStrings.meal}- ${meal.idMeal}',
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(16)),
                                child: CachedNetworkImage(
                                  imageUrl: meal.strMealThumb,
                                  placeholder: (context, url) => Center(
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation(
                                          AppColors.white.withOpacity(0.5)),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) => Container(
                                    color: AppColors.grey1,
                                    child: const Icon(Icons.broken_image,
                                        size: 50, color: AppColors.grey),
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Center(
                                child: Text(
                                  meal.strMeal,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.white,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}