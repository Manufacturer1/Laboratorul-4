import 'package:flutter/material.dart';

import 'ingredient_image_wrapper.dart';

class IngredientCard extends StatelessWidget {
  final String ingredientImageUrl;
  final String ingredientName;
  final String quantity;

  const IngredientCard({
    super.key,
    required this.ingredientImageUrl,
    required this.ingredientName,
    required this.quantity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 18),
      width: double.infinity,
      height: 76,
      decoration: BoxDecoration(
        color: const Color(0x80D9D9D9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              IngredientImageWrapper(imageUrl: ingredientImageUrl),
              const SizedBox(width: 10),
              Text(
                ingredientName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff121212),
                ),
              ),
            ],
          ),
          Text(
            quantity,
            style: const TextStyle(
              color: Color(0xffA9A9A9),
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
