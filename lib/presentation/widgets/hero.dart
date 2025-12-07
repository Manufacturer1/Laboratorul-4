import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipee_app/presentation/widgets/rating_badge.dart';

import '../controllers/details_controller.dart';
import 'bookmark_button.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final DetailsPageController controller = Get.find();

    return Obx(
          () {
        final recipe = controller.recipe;

        if (recipe == null) {
          // Show a loading placeholder until recipe is loaded
          return Container(
            width: double.infinity,
            height: 150,
            color: Colors.grey[300],
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              children: [
                // Recipe image
                Image.network(
                  recipe.image,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 150,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      width: double.infinity,
                      height: 150,
                      color: Colors.grey[300],
                      child: const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey[300],
                    width: double.infinity,
                    height: 150,
                    child: const Icon(Icons.image_not_supported, size: 50),
                  ),
                ),

                // Gradient overlay
                Container(
                  width: double.infinity,
                  height: 150,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color.fromRGBO(0, 0, 0, 0.7)],
                      stops: [0.3, 1.0],
                    ),
                  ),
                ),

                // Rating, cook time, and bookmark
                SizedBox(
                  height: 150,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        RatingBadge(rating: recipe.rating),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            const Icon(
                              Icons.access_time,
                              color: Color(0xffD9D9D9),
                              size: 15,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              recipe.cookTime,
                              style: const TextStyle(
                                color: Color(0xffD9D9D9),
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(width: 10),
                            BookmarkButton(
                              isBookmarked: recipe.isBookmarked,
                              onTap: controller.toggleBookmark,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

