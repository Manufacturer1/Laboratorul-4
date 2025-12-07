
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipee_app/presentation/widgets/rating_badge.dart';
import '../controllers/home_controller.dart';
import 'bookmark_button.dart';

class FoodCard extends StatelessWidget {
  final int recipeId;
  final String imageUrl;
  final String title;
  final String time;
  final double rating;
  final VoidCallback? onTap;

  const FoodCard({
    super.key,
    required this.recipeId,
    required this.imageUrl,
    required this.title,
    required this.time,
    required this.rating,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final homeController = Get.find<HomeController>();

    return Container(
      margin: const EdgeInsets.only(top: 70),
      width: 160,
      height: 175,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Obx(() {
            final isBookmarked = homeController.isBookmarked(recipeId);

            return Container(
              padding: const EdgeInsets.only(left: 10, bottom: 10, right: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color(0xffD9D9D9).withAlpha((0.5 * 255).toInt()),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 60,
                        child: Stack(
                          alignment: Alignment.center,
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              top: -70,
                              child: ClipOval(
                                child: Image.network(
                                  imageUrl,
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.cover,
                                  loadingBuilder: (context, child, loadingProgress) {
                                    if (loadingProgress == null) return child;
                                    return Container(
                                      width: 120,
                                      height: 120,
                                      color: Colors.grey[300],
                                      child: const Center(
                                        child: CircularProgressIndicator(strokeWidth: 2),
                                      ),
                                    );
                                  },
                                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.error, size: 40),
                                ),
                              ),
                            ),
                            Positioned(
                              right: -10,
                              top: -30,
                              child: RatingBadge(rating: rating),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        title,
                        style: const TextStyle(
                          color: Color(0xff484848),
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Time",
                            style: TextStyle(
                              color: Color(0xffA9A9A9),
                              fontWeight: FontWeight.w400,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            time,
                            style: const TextStyle(
                              color: Color(0xff484848),
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                      BookmarkButton(
                        isBookmarked: isBookmarked,
                        onTap: () => homeController.toggleBookmark(recipeId),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
