// ignore_for_file: deprecated_member_use

import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sample/constants/colors.dart';
import 'package:sample/constants/strings.dart';
import 'package:sample/presentation/bloc/favorite/favorite_bloc.dart';
import 'package:sample/presentation/bloc/favorite/favorite_event.dart';
import 'package:sample/presentation/bloc/favorite/favorite_state.dart';
import 'package:sample/presentation/bloc/meal_details/meal_details_bloc.dart';
import 'package:sample/presentation/bloc/meal_details/meal_details_event.dart';
import 'package:sample/presentation/bloc/search/search_bloc.dart';
import 'package:sample/presentation/bloc/search/search_event.dart';
import 'package:sample/presentation/bloc/search/search_state.dart';
import 'package:sample/presentation/pages/meal_details.dart';
import 'package:sample/repositories/meal_repository_impl.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<SearchBloc>().add(SearchMealsEvent(query));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.white),
        title: const Text(AppStrings.searchMeals, style: TextStyle(color: AppColors.white),),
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
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: _searchController,
                style: TextStyle(
                  color: AppColors.black,
                      fontSize: 16,
                ),
                cursorColor: AppColors.secondary,
                decoration: InputDecoration(
                  hintText: AppStrings.searchPlaceholder,
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: AppColors.grey1,
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      context.read<SearchBloc>().add(SearchMealsEvent(''));
                    },
                  )
                      : null,
                ),
                onChanged: _onSearchChanged,
              ),
            ),
            Expanded(
              child: BlocBuilder<SearchBloc, SearchState>(
                builder: (context, state) {
                  if (state.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation(AppColors.secondary),
                      ),
                    );
                  } else if (state.error != null) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.error_outline, color: AppColors.red, size: 50),
                            const SizedBox(height: 10),
                            Text(
                              '${AppStrings.error}: ${state.error}',
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: AppColors.red, fontSize: 16),
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton.icon(
                              onPressed: () {
                                context.read<SearchBloc>().add(
                                  SearchMealsEvent(_searchController.text),
                                );
                              },
                              icon: const Icon(Icons.refresh),
                              label: const Text(AppStrings.retry),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.secondary,
                                foregroundColor: AppColors.white,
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
                  } else if (state.results == null || state.results!.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.search, size: 60, color: AppColors.grey),
                          const SizedBox(height: 16),
                          Text(
                            _searchController.text.isEmpty
                                ? AppStrings.searchMealsHint
                                : '${AppStrings.noResultsFoundFor} ${_searchController.text}',
                            style: TextStyle(
                              fontSize: 18,
                              color: AppColors.lightGrey,
                            ),
                          ),
                        ],
                      ),
                    );
                  } else {
                    return ListView.builder(
                      padding: const EdgeInsets.all(12.0),
                      itemCount: state.results!.length,
                      itemBuilder: (context, index) {
                        final meal = state.results![index];
                        return Card(
                          clipBehavior: Clip.antiAlias,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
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
                            child: Row(
                              children: [
                                Hero(
                                  tag: '${AppStrings.meal} - ${meal.idMeal}',
                                  child: CachedNetworkImage(
                                    imageUrl: meal.strMealThumb,
                                    placeholder: (context, url) => Container(
                                      width: 100,
                                      height: 100,
                                      alignment: Alignment.center,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor: AlwaysStoppedAnimation(
                                            AppColors.primary.withOpacity(0.5)),
                                      ),
                                    ),
                                    errorWidget: (context, url, error) => Container(
                                      width: 100,
                                      height: 100,
                                      color: AppColors.grey1,
                                      child: const Icon(Icons.broken_image,
                                          size: 40, color: AppColors.grey),
                                    ),
                                    fit: BoxFit.cover,
                                    width: 100,
                                    height: 100,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    meal.strMeal,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.black,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                BlocBuilder<FavoriteBloc, FavoriteState>(
                                  builder: (context, favoriteState) {
                                    final isFavorite = favoriteState.favorites.any(
                                            (m) => m.idMeal == meal.idMeal);
                                    return IconButton(
                                      icon: Icon(
                                        isFavorite
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: isFavorite ? AppColors.red : AppColors.grey,
                                      ),
                                      onPressed: () {
                                        context.read<FavoriteBloc>().add(
                                          ToggleFavoriteFromListEvent(meal),
                                        );
                                      },
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}