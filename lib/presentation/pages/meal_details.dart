// // ignore_for_file: deprecated_member_use
//
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:sample/presentation/bloc/meal_details/meal_details_bloc.dart';
// import 'package:sample/presentation/bloc/meal_details/meal_details_event.dart';
// import 'package:sample/presentation/bloc/meal_details/meal_details_state.dart';
//
// class MealDetailScreen extends StatelessWidget {
//   final String mealId;
//
//   const MealDetailScreen({super.key, required this.mealId});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         title: const Text(
//           'Meal Details',
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             shadows: [
//               Shadow(blurRadius: 10.0, color: Colors.black54, offset: Offset(2, 2)),
//             ],
//           ),
//         ),
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: BlocBuilder<MealDetailBloc, MealDetailState>(
//         builder: (context, state) {
//           if (state.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (state.error != null) {
//             return Center(child: Text('Error: ${state.error}'));
//           } else if (state.mealDetail == null) {
//             return const Center(child: Text('Meal details not found'));
//           }
//
//           final meal = state.mealDetail!;
//
//           return SingleChildScrollView(
//             child: Column(
//               children: [
//                 /// 🔥 Stunning Image Section
//                 Stack(
//                   children: [
//                     CachedNetworkImage(
//                       imageUrl: meal.strMealThumb,
//                       fit: BoxFit.cover,
//                       width: double.infinity,
//                       height: 400,
//                       placeholder: (context, url) => Container(
//                         height: 400,
//                         color: Colors.grey[200],
//                         child: const Center(child: CircularProgressIndicator()),
//                       ),
//                       errorWidget: (context, url, error) => Container(
//                         height: 400,
//                         color: Colors.grey[200],
//                         child: const Icon(Icons.fastfood, size: 60, color: Colors.grey),
//                       ),
//                     ),
//
//                     // Gradient overlay
//                     Container(
//                       height: 400,
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           colors: [
//                             Colors.black.withOpacity(0.6),
//                             Colors.transparent,
//                             Colors.black.withOpacity(0.3),
//                           ],
//                           begin: Alignment.topCenter,
//                           end: Alignment.bottomCenter,
//                         ),
//                       ),
//                     ),
//
//                     // Favorite button
//                     Positioned(
//                       top: 50,
//                       right: 20,
//                       child: Material(
//                           color: Colors.white,
//                           shape: const CircleBorder(),
//                           elevation: 6,
//                           child: IconButton(
//                             icon: Icon(
//                               state.isFavorite ? Icons.favorite : Icons.favorite_border,
//                               color: state.isFavorite ? Colors.red : Colors.grey[700],
//                               size: 28,
//                             ),
//                             onPressed: () {
//                               print('tapped on Favorite');
//                               context.read<MealDetailBloc>().add(
//                                 ToggleFavoriteEvent(meal.toMeal(), state.isFavorite),
//                               );
//                             },
//                           ),
//                         ),
//                       ),
//
//                     // Meal name text
//                     Positioned(
//                       bottom: 20,
//                       left: 20,
//                       right: 20,
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.85),
//                           borderRadius: BorderRadius.circular(12),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.1),
//                               blurRadius: 10,
//                               spreadRadius: 2,
//                             ),
//                           ],
//                         ),
//                         child: Text(
//                           meal.strMeal,
//                           textAlign: TextAlign.center,
//                           style: const TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.bold,
//                             color: Color(0xFF6A11CB),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 24),
//
//                 /// 🔹 Category Chip
//                 if (meal.strCategory != null)
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     decoration: BoxDecoration(
//                       gradient: const LinearGradient(
//                         colors: [
//                           Color(0xFF4743EF),
//                           Color(0xFF8432DF),
//                           Color(0xFFC020D0),
//                         ],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                       borderRadius: BorderRadius.circular(20),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.purple.withOpacity(0.3),
//                           blurRadius: 10,
//                           offset: const Offset(0, 4),
//                         ),
//                       ],
//                     ),
//                     child: Text(
//                       meal.strCategory!,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//
//                 const SizedBox(height: 30),
//
//                 /// 🍴 Ingredients
//                 _buildCardSection(
//                   title: "Ingredients",
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: List.generate(meal.ingredients.length, (index) {
//                       return Padding(
//                         padding: const EdgeInsets.only(bottom: 10),
//                         child: Row(
//                           children: [
//                             const Icon(Icons.circle, size: 8, color: Color(0xFF9C27B0)),
//                             const SizedBox(width: 10),
//                             Expanded(
//                               child: Text(
//                                 '${meal.measures[index]} ${meal.ingredients[index]}',
//                                 style: const TextStyle(fontSize: 16, color: Colors.black),
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     }),
//                   ),
//                 ),
//
//                 const SizedBox(height: 30),
//
//                 /// 📋 Instructions
//                 _buildCardSection(
//                   title: "Instructions",
//                   child: Text(
//                     meal.strInstructions,
//                     style: const TextStyle(
//                       fontSize: 16,
//                       height: 1.6,
//                       color: Colors.black87,
//                     ),
//                   ),
//                 ),
//
//                 if (meal.strYoutube != null && meal.strYoutube!.isNotEmpty) ...[
//                   const SizedBox(height: 30),
//                   ElevatedButton.icon(
//                     onPressed: () {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           content: Text('Opening YouTube: ${meal.strYoutube}'),
//                           backgroundColor: const Color(0xFF6A11CB),
//                         ),
//                       );
//                     },
//                     icon: const Icon(Icons.play_circle_fill, size: 28, color: Colors.white,),
//                     label: const Text('Watch Tutorial', style: TextStyle(fontSize: 18)),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.red[600],
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                     ),
//                   ),
//                 ],
//
//                 const SizedBox(height: 50),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildCardSection({required String title, required Widget child}) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 16),
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.9),
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.12),
//             blurRadius: 20,
//             spreadRadius: 30,
//
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: const TextStyle(
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//               color: Color(0xFF6A11CB),
//             ),
//           ),
//           const SizedBox(height: 12),
//           child,
//         ],
//       ),
//     );
//   }
// }




// ignore_for_file: deprecated_member_use

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sample/constants/colors.dart';
import 'package:sample/constants/strings.dart';
import 'package:sample/presentation/bloc/meal_details/meal_details_bloc.dart';
import 'package:sample/presentation/bloc/meal_details/meal_details_event.dart';
import 'package:sample/presentation/bloc/meal_details/meal_details_state.dart';
import 'package:url_launcher/url_launcher.dart';

class MealDetailScreen extends StatelessWidget {
  final String mealId;

  const MealDetailScreen({super.key, required this.mealId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          AppStrings.mealDetails,
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(
                blurRadius: 10.0,
                color: AppColors.black54,
                offset: Offset(2.0, 2.0),
              ),
            ],
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primary.withOpacity(0.9),
                AppColors.secondary.withOpacity(0.9),
                // const Color(0xFFC020D0).withOpacity(0.9),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.secondary.withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
        ),
        backgroundColor: AppColors.transparent,
        elevation: 0,
      ),
      body: Container(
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
        child: BlocBuilder<MealDetailBloc, MealDetailState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state.error != null) {
              return Center(
                child: Text('${AppStrings.error}: ${state.error}'),
              );
            } else if (state.mealDetail == null) {
              return const Center(child: Text(AppStrings.noMealsFound));
            }

            final meal = state.mealDetail!;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Hero(
                    tag: '${AppStrings.meal}- ${meal.idMeal}',
                    child: Container(
                      height: 380,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.secondary.withOpacity(0.25),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          CachedNetworkImage(
                            imageUrl: meal.strMealThumb,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              color: AppColors.grey2,
                              child: const Center(
                                child: CircularProgressIndicator(),
                              ),
                            ),
                            errorWidget: (context, url, error) => Container(
                              color: AppColors.grey2,
                              child: const Center(
                                child: Icon(Icons.fastfood, size: 60, color: AppColors.grey),
                              ),
                            ),
                          ),
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.black.withOpacity(0.4),
                                    AppColors.transparent,
                                    AppColors.black.withOpacity(0.3),
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 20,
                            left: 20,
                            right: 20,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                              decoration: BoxDecoration(
                                color: AppColors.white.withOpacity(0.85),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                meal.strMeal,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.secondary,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 16,
                            right: 16,
                            child: Material(
                              color: AppColors.white,
                              shape: const CircleBorder(),
                              elevation: 5,
                              child: IconButton(
                                icon: Icon(
                                  state.isFavorite ? Icons.favorite : Icons.favorite_border,
                                  color: state.isFavorite ? AppColors.red : AppColors.lightGrey,
                                  size: 26,
                                ),
                                onPressed: () {
                                  context.read<MealDetailBloc>().add(
                                    ToggleFavoriteEvent(
                                      meal.toMeal(),
                                      state.isFavorite,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (meal.strCategory != null)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.secondary.withOpacity(0.3),
                            blurRadius: 10,
                            spreadRadius: 2,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Text(
                        meal.strCategory!,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                  const SizedBox(height: 30),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          AppStrings.ingredients,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.secondary,
                          ),
                        ),
                        const SizedBox(height: 15),
                        ...List.generate(meal.ingredients.length, (index) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Row(
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: AppColors.secondary,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    '${meal.measures[index]} ${meal.ingredients[index]}',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: AppColors.black87,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          AppStrings.instructions,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.secondary,
                          ),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          meal.strInstructions,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.6,
                            color: AppColors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),

                  if(meal.strYoutube != null && meal.strYoutube!.isNotEmpty) ...[
                    const SizedBox(height: 30,),
                    Center(
                      child: ElevatedButton.icon(
                          onPressed: () => _launchYouTubeUrl(context, meal.strYoutube!),
                          icon: const Icon(Icons.play_circle_fill, size: 28, color: AppColors.white,),
                          label: const Text(AppStrings.watchTutorial, 
                            style: TextStyle(
                                fontSize: 18, 
                                color: AppColors.white,
                            ),
                          ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.red700,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                          shape:  RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          )
                        ),
                      )
                    )
                  ],
                  const SizedBox(height: 40),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
  Future<void> _launchYouTubeUrl(BuildContext context, String url) async {
    String processedUrl = url.trim();
    if (!processedUrl.startsWith('http')) {
      processedUrl = 'https://$processedUrl';
    }

    try {
      final uri = Uri.parse(processedUrl);

      if (await canLaunchUrl(uri)) {
        final launched = await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );

        if (!launched && context.mounted) {
          _showErrorSnackbar(context, 'Could not launch YouTube');
        }
      } else if (context.mounted) {
        _showErrorSnackbar(context, 'No app available to handle YouTube link');
      }
    } on PlatformException catch (e) {
      if (context.mounted) {
        _showErrorSnackbar(context, '${AppStrings.error}: ${e.message}');
      }
    } catch (e) {
      if (context.mounted) {
        _showErrorSnackbar(context, 'An unexpected error occurred');
      }
    }
  }

  void _showErrorSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.black45,
        duration: const Duration(seconds: 3),
      ),
    );
  }
}