import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipee_app/presentation/widgets/review.dart';

import '../controllers/home_controller.dart';
import '../views/pages/recipe_details_page.dart';


class ReviewWrapper extends StatelessWidget {
  const ReviewWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = Get.find<HomeController>();

    return Obx(() {
      if (homeController.newRecipes.isEmpty) {
        return const SizedBox(); // Or a loader
      }

      return Padding(
        padding: const EdgeInsets.only(left: 30, top: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "New Recipes",
              style: TextStyle(
                color: Color(0xff000000),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: homeController.newRecipes.map((recipe) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Review(
                      imageUrl: recipe.image,
                      title: recipe.name,
                      time: recipe.time,
                      reviewerIcon: recipe.authorImage,
                      reviewerName: recipe.author,
                      onTap: () {

                        Get.to(() => const RecipeDetailsPage());
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      );
    });
  }
}
