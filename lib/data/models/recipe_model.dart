import '../../domain/entities/recipe_entity.dart';

class RecipeModel {
  final int id;
  final String name;
  final double rating;
  final String time;
  final bool isBookmarked;
  final String image;

  RecipeModel({
    required this.id,
    required this.name,
    required this.rating,
    required this.time,
    required this.isBookmarked,
    required this.image,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      time: json['time'] ?? '',
      isBookmarked: json['is_bookmarked'] ?? false,
      image: json['image'] ?? '',
    );
  }
  RecipeEntity toEntity() {
    return RecipeEntity(
      id: id,
      name: name,
      rating: rating,
      time: time,
      isBookmarked: isBookmarked,
      image: image,
    );
  }
}
