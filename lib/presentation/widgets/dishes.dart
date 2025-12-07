import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../views/pages/recipe_details_page.dart';
import 'food_card.dart';

class Dishes extends StatelessWidget {
  const Dishes({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Obx(
          () {
        if (controller.isLoading.value) {
          return const Padding(
            padding: EdgeInsets.only(top: 80),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        return Padding(
          padding: const EdgeInsets.only(left: 30),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: controller.recipes.map((recipe) {
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: FoodCard(
                    recipeId: recipe.id,
                    imageUrl: recipe.image,
                    title: recipe.name,
                    time: recipe.time,
                    rating: recipe.rating,
                    onTap: () {
                      Get.toNamed('/recipe_details');
                    },
                  ),
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}
